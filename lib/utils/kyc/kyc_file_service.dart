import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';

/// A file chosen by the user and ready to be sent (JPG, PNG or PDF, at most 5 MB).
class KycPickedFile {
  const KycPickedFile({required this.path, required this.name, required this.bytes, this.sourcePaths = const []});
  final String path;
  final String name;
  final int bytes;

  /// Files this one was made from (the copy of the chooser before a conversion): they are
  /// removed together with it.
  final List<String> sourcePaths;
}

/// What the cleanup of identity files needs from the device. Faked in tests.
abstract class KycFileSystem {
  /// Folders the app may clean: temporary and cache folders only.
  List<String> get temporaryRoots;

  /// Deletes a file; never throws.
  Future<void> delete(String path);

  /// Empties the cache of the file chooser.
  Future<void> clearPickerCache();
}

class DeviceKycFileSystem implements KycFileSystem {
  const DeviceKycFileSystem();

  @override
  List<String> get temporaryRoots => [Directory.systemTemp.path];

  @override
  Future<void> delete(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (e) {
      debugPrint('KYC temporary file not deleted: $e');
    }
  }

  @override
  Future<void> clearPickerCache() async {
    try {
      await FilePicker.platform.clearTemporaryFiles();
    } catch (e) {
      debugPrint('KYC picker cache not cleared: $e');
    }
  }
}

/// True only for a file inside a temporary or cache folder of the app (or the chooser's own
/// folder). A file anywhere else (the user's own picture, a document) is never deleted.
bool isKycTemporaryPath(String path, List<String> roots) {
  final normal = path.replaceAll('\\', '/');
  if (normal.split('/').contains('..')) return false;
  if (normal.contains('/file_picker/')) return true;
  for (final root in roots) {
    final clean = root.replaceAll('\\', '/').replaceAll(RegExp(r'/+$'), '');
    if (clean.isNotEmpty && normal.startsWith('$clean/')) return true;
  }
  return false;
}

/// Removes the temporary files of a document (silent when something fails).
Future<void> discardKycPaths(Iterable<String> paths, KycFileSystem fs) async {
  for (final path in paths) {
    if (!isKycTemporaryPath(path, fs.temporaryRoots)) continue;
    try {
      await fs.delete(path);
    } catch (_) {
      // never blocks the screen
    }
  }
}

Future<void> discardKycFile(KycPickedFile file, KycFileSystem fs) =>
    discardKycPaths([file.path, ...file.sourcePaths], fs);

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
  KycFileSystem fileSystem = const DeviceKycFileSystem(),
}) async {
  final extension = kycExtension(name);
  if (!kycPickableExtensions.contains(extension)) {
    await discardKycPaths([path], fileSystem);
    throw const KycFileException(KycFileError.type);
  }
  final convert = converter ?? _defaultConverter;
  final length = lengthOf ?? (String p) => File(p).length();
  final stamp = (now ?? DateTime.now()).microsecondsSinceEpoch;
  var currentPath = path;
  var currentName = name;
  var currentBytes = bytes;
  final sources = <String>[];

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
    sources.add(currentPath);
    currentPath = produced;
    currentName = '${name.replaceAll(RegExp(r'\.[^./\\]+$'), '')}.jpg';
    currentBytes = await length(produced);
  }

  try {
    if (extension == 'heic' || extension == 'heif') {
      await toJpeg(85, 2400);
    }
    if (currentBytes > kycMaxFileBytes && kycExtension(currentName) != 'pdf') {
      await toJpeg(75, 2000);
    }
    final problem = validateKycFile(name: currentName, bytes: currentBytes);
    if (problem != null) throw KycFileException(problem);
  } catch (_) {
    // A refused file must not stay on the phone: the copy of the chooser and any conversion go.
    await discardKycPaths({path, currentPath, ...sources}, fileSystem);
    rethrow;
  }
  return KycPickedFile(path: currentPath, name: currentName, bytes: currentBytes, sourcePaths: sources);
}

/// Where the document comes from: the photo library (a picture of the document) or the
/// files of the phone (a PDF, a scan).
enum KycPickSource { photos, files }

/// Opens the system chooser. Faked in tests.
abstract class KycFilePicker {
  /// Null when the user cancelled; throws [KycFileException] for a refused file.
  Future<KycPickedFile?> pick({KycPickSource source = KycPickSource.files});

  /// Removes the temporary files of a picked document (after the upload, a cancel or a replacement).
  Future<void> discard(KycPickedFile file);

  /// Empties the cache of the chooser (identity pictures must not linger on the phone).
  Future<void> clearTemporary();
}

class DeviceKycFilePicker implements KycFilePicker {
  const DeviceKycFilePicker({this.fileSystem = const DeviceKycFileSystem()});

  final KycFileSystem fileSystem;

  @override
  Future<void> discard(KycPickedFile file) => discardKycFile(file, fileSystem);

  @override
  Future<void> clearTemporary() => fileSystem.clearPickerCache();

  /// A chooser already open: a second call is ignored (two native choosers at once crash the app, D9).
  static bool _picking = false;

  @override
  Future<KycPickedFile?> pick({KycPickSource source = KycPickSource.files}) async {
    if (_picking) return null;
    _picking = true;
    final photos = source == KycPickSource.photos;
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(
        type: photos ? FileType.image : FileType.custom,
        allowedExtensions: photos ? null : kycPickableExtensions,
        allowMultiple: false,
        // The app converts and checks the picture itself (HEIC, size): no silent recompression.
        compressionQuality: 0,
      );
    } catch (e) {
      // D9: "file_picker_error: Failed to process any images/video" (picture not readable by the chooser). The chooser's
      // cache is emptied so that the next choice starts clean, and the user gets a message instead of an unhandled error.
      debugPrint('KYC file chooser error: $e');
      await fileSystem.clearPickerCache();
      throw const KycFileException(KycFileError.unreadable);
    } finally {
      _picking = false;
    }
    final file = result?.files.single;
    final path = file?.path;
    if (file == null || path == null) return null;
    return prepareKycFile(
      path: path,
      name: file.name,
      bytes: file.size,
      outputDirectory: Directory.systemTemp.path,
      fileSystem: fileSystem,
    );
  }
}
