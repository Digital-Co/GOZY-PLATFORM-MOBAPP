import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';

void main() {
  final lengths = <String, int>{};
  Future<int> lengthOf(String path) async => lengths[path] ?? 1000;

  Future<KycPickedFile> prepare(String name, int bytes, {KycJpegConverter? converter}) => prepareKycFile(
        path: '/tmp/$name',
        name: name,
        bytes: bytes,
        outputDirectory: '/out',
        converter: converter,
        lengthOf: lengthOf,
        now: DateTime(2026, 11, 7),
      );

  setUp(lengths.clear);

  test('a JPEG, a PNG and a PDF under the limit are kept as they are', () async {
    for (final name in ['a.jpg', 'a.png', 'a.pdf']) {
      final file = await prepare(name, 2000);
      expect(file.path, '/tmp/$name');
      expect(file.name, name);
      expect(file.bytes, 2000);
    }
  });

  test('HEIC and HEIF are converted to JPEG before the upload', () async {
    String? seenSource;
    Future<String?> converter(String source, String target, {required int quality, required int maxSide}) async {
      seenSource = source;
      lengths[target] = 3000;
      return target;
    }

    final file = await prepare('IMG_001.HEIC', 4000, converter: converter);
    expect(seenSource, '/tmp/IMG_001.HEIC');
    expect(file.name, 'IMG_001.jpg');
    expect(file.path, startsWith('/out/'));
    expect(file.bytes, 3000);
    expect(validateKycFile(name: file.name, bytes: file.bytes), isNull);
  });

  test('a failed conversion is refused, not sent', () async {
    Future<String?> broken(String s, String t, {required int quality, required int maxSide}) async => null;
    expect(() => prepare('a.heif', 10, converter: broken), throwsA(isA<KycFileException>()));
  });

  test('a picture above 5 MB gets one compression attempt and is kept when it fits', () async {
    var calls = 0;
    Future<String?> converter(String source, String target, {required int quality, required int maxSide}) async {
      calls++;
      lengths[target] = kycMaxFileBytes - 10;
      return target;
    }

    final file = await prepare('big.png', kycMaxFileBytes + 1, converter: converter);
    expect(calls, 1);
    expect(file.name, 'big.jpg');
    expect(file.bytes, kycMaxFileBytes - 10);
  });

  test('a picture still too large after the attempt is refused', () async {
    Future<String?> converter(String source, String target, {required int quality, required int maxSide}) async {
      lengths[target] = kycMaxFileBytes + 5;
      return target;
    }

    await expectLater(
      prepare('big.jpg', kycMaxFileBytes + 1, converter: converter),
      throwsA(isA<KycFileException>().having((e) => e.error, 'error', KycFileError.tooLarge)),
    );
  });

  test('a PDF above 5 MB is refused (never shrunk)', () async {
    var calls = 0;
    Future<String?> converter(String s, String t, {required int quality, required int maxSide}) async {
      calls++;
      return t;
    }

    await expectLater(
      prepare('big.pdf', kycMaxFileBytes + 1, converter: converter),
      throwsA(isA<KycFileException>().having((e) => e.error, 'error', KycFileError.tooLarge)),
    );
    expect(calls, 0);
  });

  test('another type, or an empty file, is refused with the matching error', () async {
    await expectLater(prepare('a.gif', 100), throwsA(isA<KycFileException>().having((e) => e.error, 'error', KycFileError.type)));
    await expectLater(prepare('a.docx', 100), throwsA(isA<KycFileException>().having((e) => e.error, 'error', KycFileError.type)));
    await expectLater(prepare('a.jpg', 0), throwsA(isA<KycFileException>().having((e) => e.error, 'error', KycFileError.empty)));
  });
}
