import 'package:get/get.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart' show kycMaxFileMegabytes;
import 'package:gozy/utils/kyc/kyc_texts.dart';

/// Translates a KYC key (`kyc_*`). The texts are downloaded with the language
/// files; while a key is missing there, the French or English fallback of
/// kyc_texts.dart is used instead of the raw key.
///
/// The size limit is always available as `@size` (megabytes), from the same
/// constant that the checks use, so a text never carries its own number.
String kycText(String key, [Map<String, String>? params]) {
  final all = {'size': '$kycMaxFileMegabytes', ...?params};
  final translated = key.trParams(all);
  if (translated != key && translated.isNotEmpty) return translated;
  return kycFallbackText(key, languageCode: Get.locale?.languageCode, params: all);
}

/// Fallback text for [key] (French for `fr`, English otherwise).
String kycFallbackText(String key, {String? languageCode, Map<String, String>? params}) {
  final fr = languageCode == 'fr';
  final map = fr ? kycTextFr : kycTextEn;
  final h4 = fr ? kycTextFrH4 : kycTextEnH4;
  var text = map[key] ?? h4[key] ?? kycTextEn[key] ?? kycTextEnH4[key] ?? key;
  // Longest names first so a name is never half-replaced by a shorter one.
  final names = params?.keys.toList()?..sort((a, b) => b.length.compareTo(a.length));
  for (final name in names ?? const <String>[]) {
    text = text.replaceAll('@$name', params![name]!);
  }
  return text;
}
