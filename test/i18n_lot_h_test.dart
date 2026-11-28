import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Lot H8: every key delivered by the blocks in `Docs/flutter-i18n-*.json`
/// has its constant in app_lang.dart and a text in the English and French
/// language files of the app (`GOZY-WEB/mobile_languages/flutter_app/{en,fr}.json`).
/// As for the previous lots, the other languages get no new key: the app shows
/// the French or English fallback texts of the code.
/// Docs and GOZY-WEB live outside this repository: the tests are skipped
/// when they are not found (CI, other machine).

Directory? _sibling(String name) {
  // From the repository (GOZY/GOZY-FLUTTER) or from a worktree
  // (GOZY/GOZY-FLUTTER/.claude/worktrees/<name>).
  for (final path in ['../$name', '../../$name', '../../../../$name']) {
    final dir = Directory(path);
    if (dir.existsSync()) return dir;
  }
  return null;
}

final _checkWording = RegExp(r'check[\s-]?(in|out)', caseSensitive: false);
final _param = RegExp(r'@[a-zA-Z]+');

List<String> _params(String text) => _param.allMatches(text).map((m) => m.group(0)!).toList()..sort();

void main() {
  final docs = _sibling('Docs');
  final web = _sibling('GOZY-WEB');
  final sources = docs == null
      ? <File>[]
      : (docs.listSync().whereType<File>().where((f) {
          final name = f.uri.pathSegments.last;
          return name.startsWith('flutter-i18n-') && name.endsWith('.json');
        }).toList()
        ..sort((a, b) => a.path.compareTo(b.path)));

  // key -> {en, fr}
  final keys = <String, Map<String, String>>{};
  for (final file in sources) {
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final en = Map<String, String>.from(json['en'] as Map);
    final fr = Map<String, String>.from(json['fr'] as Map);
    for (final key in en.keys) {
      keys[key] = {'en': en[key]!, 'fr': fr[key]!};
    }
  }
  final lotH = sources.where((f) => RegExp(r'flutter-i18n-h\d+\.json$').hasMatch(f.path)).toList();

  test('every lot H key (Docs/flutter-i18n-h*.json) has its constant in app_lang.dart', () {
    final constants = RegExp(r"const String (\w+) =\s*'\1';")
        .allMatches(File('lib/resources/app_lang.dart').readAsStringSync())
        .map((m) => m.group(1)!)
        .toSet();
    expect(lotH, isNotEmpty);
    for (final file in lotH) {
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final missing = (json['en'] as Map).keys.where((k) => !constants.contains(k)).toList();
      expect(missing, isEmpty, reason: file.path);
    }
  }, skip: docs == null ? 'Docs folder not found' : null);

  test('the English and French language files contain every key of Docs/flutter-i18n-*.json', () {
    final dir = Directory('${web!.path}/mobile_languages/flutter_app');
    final files = [File('${dir.path}/en.json'), File('${dir.path}/fr.json')];
    for (final file in files) {
      final language = file.uri.pathSegments.last.replaceAll('.json', '');
      final texts = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final missing = keys.keys.where((k) => texts[k] is! String || (texts[k] as String).trim().isEmpty).toList();
      expect(missing, isEmpty, reason: '$language: missing keys');
      for (final entry in keys.entries) {
        final text = texts[entry.key] as String;
        expect(_params(text), _params(entry.value['en']!), reason: '$language: parameters of ${entry.key}');
        expect(_checkWording.hasMatch(text), isFalse, reason: '$language: "check-in/check-out" in ${entry.key}');
        expect(text, entry.value[language], reason: '$language: ${entry.key} differs from the Docs file');
      }
    }
  }, skip: docs == null || web == null ? 'Docs or GOZY-WEB folder not found' : null);
}
