import 'package:intl/intl.dart';
import 'package:gozy/utils/localized_date_time.dart';

/// Date and time of an ISO timestamp sent by the API, in the user language
/// and local time zone ("" when the value is missing or unreadable).
String formatInspectionDateTime(String? iso, String locale) {
  final value = _parse(iso);
  if (value == null) return '';
  return '${LocalizedDateTime.mediumDate(value, locale)} ${LocalizedDateTime.time(value, locale)}';
}

/// Date only.
String formatInspectionDate(String? iso, String locale) {
  final value = _parse(iso);
  if (value == null) return '';
  return LocalizedDateTime.mediumDate(value, locale);
}

DateTime? _parse(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  final text = raw.trim();
  // Some dates reach the app as epoch milliseconds.
  if (RegExp(r'^\d{9,}$').hasMatch(text)) {
    return DateTime.fromMillisecondsSinceEpoch(int.parse(text)).toLocal();
  }
  return DateTime.tryParse(text)?.toLocal();
}

/// Amount in the currency of the reservation ("100 000 XAF"). Disputes never
/// convert: the deposit and the claim stay in their currency.
String formatInspectionMoney(num? amount, String? currency, String locale) {
  if (amount == null) return '-';
  String number;
  try {
    number = NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: amount % 1 == 0 ? 0 : 2).format(amount);
  } catch (_) {
    number = amount % 1 == 0 ? amount.toInt().toString() : amount.toStringAsFixed(2);
  }
  final code = (currency ?? '').trim();
  return code.isEmpty ? number : '$number $code';
}
