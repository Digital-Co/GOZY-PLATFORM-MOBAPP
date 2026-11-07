import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';

/// A file chosen by the user and ready to be sent (JPG, PNG or PDF, at most 5 MB).
class KycPickedFile {
  const KycPickedFile({required this.path, required this.name, required this.bytes});
  final String path;
  final String name;
  final int bytes;
}

/// Why a file chosen by the user was not kept.
class KycFileException implements Exception {
  const KycFileException(this.error);
  final KycFileError error;
  @override
  String toString() => 'KycFileException($error)';
}

/// Converts or shrinks a picture to JPEG; returns the new path or null.
typedef KycJpegConverter = Future<String?> Function(String source, String target, {required int quality, required int maxSide});

Future<String?> _defaultConverter(String source, String target, {required int quality, required int maxSide}) async {
  final result = await FlutterImageCompress.compressAndGetFile(
    source,
    target,
    minWidth: maxSide,
    minHeight: maxSide,
    quality: quality,
    format: CompressFormat.jpeg,
    keepExif: false,
    autoCorrectionAngle: true,
  );
  return result?.path;
}

/// Checks a picked file and prepares it for the upload.
///
/// The server only accepts JPEG, PNG and PDF (contract §4), so HEIC and HEIF
/// pictures are converted to JPEG here. A JPEG or PNG above the limit gets one
/// compression attempt; anything still too large, empty or of another type is
/// refused with a [KycFileException] (the server rechecks everything).
Future<KycPickedFile> prepareKycFile({
  required String path,
  required String name,
  required int bytes,
  required String outputDirectory,
  KycJpegConverter? converter,
  Future<int> Function(String path)? lengthOf,
  DateTime? now,
}) async {
  final extension = kycExtension(name);
  if (!kycPickableExtensions.contains(extension)) {
    throw const KycFileException(KycFileError.type);
  }
  final convert = converter ?? _defaultConverter;
  final length = lengthOf ?? (String p) => File(p).length();
  final stamp = (now ?? DateTime.now()).microsecondsSinceEpoch;
  var currentPath = path;
  var currentName = name;
  var currentBytes = bytes;

  Future<void> toJpeg(int quality, int maxSide) async {
    final target = '$outputDirectory/kyc_${stamp}_$quality.jpg';
    String? produced;
    try {
      produced = await convert(currentPath, target, quality: quality, maxSide: maxSide);
    } catch (e) {
      debugPrint('KYC picture conversion failed: $e');
      throw const KycFileException(KycFileError.type);
    }
    if (produced == null) throw const KycFileException(KycFileError.type);
    currentPath = produced;
    currentName = '${name.replaceAll(RegExp(r'\.[^./\\]+$'), '')}.jpg';
    currentBytes = await length(produced);
  }

  if (extension == 'heic' || extension == 'heif') {
    await toJpeg(85, 2400);
  }
  if (currentBytes > kycMaxFileBytes && kycExtension(currentName) != 'pdf') {
    await toJpeg(75, 2000);
  }
  final problem = validateKycFile(name: currentName, bytes: currentBytes);
  if (problem != null) throw KycFileException(problem);
  return KycPickedFile(path: currentPath, name: currentName, bytes: currentBytes);
}

/// Where the document comes from: the photo library (a picture of the document) or the
/// files of the phone (a PDF, a scan).
enum KycPickSource { photos, files }

/// Opens the system chooser. Faked in tests.
abstract class KycFilePicker {
  /// Null when the user cancelled; throws [KycFileException] for a refused file.
  Future<KycPickedFile?> pick({KycPickSource source = KycPickSource.files});
}

class DeviceKycFilePicker implements KycFilePicker {
  const DeviceKycFilePicker();

  @override
  Future<KycPickedFile?> pick({KycPickSource source = KycPickSource.files}) async {
    final photos = source == KycPickSource.photos;
    final result = await FilePicker.platform.pickFiles(
      type: photos ? FileType.image : FileType.custom,
      allowedExtensions: photos ? null : kycPickableExtensions,
      allowMultiple: false,
      // The app converts and checks the picture itself (HEIC, size): no silent recompression.
      compressionQuality: 0,
    );
    final file = result?.files.single;
    final path = file?.path;
    if (file == null || path == null) return null;
    return prepareKycFile(
      path: path,
      name: file.name,
      bytes: file.size,
      outputDirectory: Directory.systemTemp.path,
    );
  }
}
