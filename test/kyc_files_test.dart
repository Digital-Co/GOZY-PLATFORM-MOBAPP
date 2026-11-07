import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';

import 'support/kyc_fakes.dart';

void main() {
  cleanupTests();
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

void cleanupTests() {
  group('cleanup of identity files', () {
    test('only temporary or cache files are ever deleted', () {
      const roots = ['/var/tmp/app'];
      expect(isKycTemporaryPath('/var/tmp/app/kyc_1.jpg', roots), isTrue);
      expect(isKycTemporaryPath('/data/user/0/app/cache/file_picker/1/cni.jpg', roots), isTrue);
      expect(isKycTemporaryPath('/var/mobile/Media/DCIM/IMG_1.jpg', roots), isFalse);
      expect(isKycTemporaryPath('/var/tmp/app/../secret.jpg', roots), isFalse);
      expect(isKycTemporaryPath('/var/tmp/application/x.jpg', roots), isFalse);
    });

    test('a file and the files it was made from are deleted, silently', () async {
      final fs = FakeKycFileSystem();
      await discardKycFile(
        const KycPickedFile(path: '/tmp/app/kyc_1.jpg', name: 'a.jpg', bytes: 1, sourcePaths: ['/tmp/app/file_picker/a.heic', '/home/user/original.heic']),
        fs,
      );
      expect(fs.deleted, ['/tmp/app/kyc_1.jpg', '/tmp/app/file_picker/a.heic']);
      final failing = FakeKycFileSystem(failDelete: true);
      await discardKycFile(const KycPickedFile(path: '/tmp/app/x.jpg', name: 'x.jpg', bytes: 1), failing); // no throw
    });

    test('the device picker discards and clears through its file system', () async {
      final fs = FakeKycFileSystem();
      final picker = DeviceKycFilePicker(fileSystem: fs);
      await picker.discard(const KycPickedFile(path: '/tmp/app/x.jpg', name: 'x.jpg', bytes: 1));
      await picker.clearTemporary();
      expect(fs.deleted, ['/tmp/app/x.jpg']);
      expect(fs.clears, 1);
    });

    test('a converted picture remembers the chooser copy; a refused file leaves nothing behind', () async {
      final fs = FakeKycFileSystem();
      Future<String?> converter(String s, String t, {required int quality, required int maxSide}) async => t;
      final kept = await prepareKycFile(
        path: '/tmp/app/file_picker/IMG.heic', name: 'IMG.heic', bytes: 100, outputDirectory: '/tmp/app',
        converter: converter, lengthOf: (_) async => 50, fileSystem: fs,
      );
      expect(kept.sourcePaths, ['/tmp/app/file_picker/IMG.heic']);
      expect(fs.deleted, isEmpty);
      await expectLater(
        prepareKycFile(
          path: '/tmp/app/file_picker/big.png', name: 'big.png', bytes: kycMaxFileBytes + 1, outputDirectory: '/tmp/app',
          converter: converter, lengthOf: (_) async => kycMaxFileBytes + 5, fileSystem: fs,
        ),
        throwsA(isA<KycFileException>()),
      );
      expect(fs.deleted, containsAll(['/tmp/app/file_picker/big.png']));
      expect(fs.deleted.length, greaterThanOrEqualTo(2)); // the chooser copy and the compressed attempt
      fs.deleted.clear();
      await expectLater(
        prepareKycFile(path: '/tmp/app/file_picker/a.gif', name: 'a.gif', bytes: 10, outputDirectory: '/tmp/app', fileSystem: fs),
        throwsA(isA<KycFileException>()),
      );
      expect(fs.deleted, ['/tmp/app/file_picker/a.gif']);
    });
  });
}
