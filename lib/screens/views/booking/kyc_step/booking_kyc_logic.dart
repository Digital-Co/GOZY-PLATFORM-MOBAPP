import 'dart:convert';

import 'package:gozy/utils/kyc/kyc_models.dart';

// Pure helpers of the KYC step of the booking (client feedback R5), same rules as the Web
// (GOZY-WEB/src/helpers/kycBookingStep.js). No Flutter, no network: the server (kycGate) stays the
// last barrier, the app only reads getMyKyc("renter") to show the screen.

/// Steps of the booking, in the exact order validated on the Web:
/// profile photo → confirmed e-mail → identity verification (KYC) → information → payment.
enum BookingStep { profilePhoto, emailVerification, kyc, information, payment }

/// First step the renter still has to go through. [kycPassed] is true once the KYC step let the
/// renter continue (validated KYC, or an answer that could not be read: the server decides then).
BookingStep nextBookingStep({
  required bool hasProfilePhoto,
  required bool emailConfirmed,
  required bool kycPassed,
  bool informationDone = false,
}) {
  if (!hasProfilePhoto) return BookingStep.profilePhoto;
  if (!emailConfirmed) return BookingStep.emailVerification;
  if (!kycPassed) return BookingStep.kyc;
  if (!informationDone) return BookingStep.information;
  return BookingStep.payment;
}

/// One line of the screen (driving licence, then identity document).
class BookingKycRow {
  const BookingKycRow({
    required this.typeCode,
    required this.titleKey,
    required this.hintKey,
    required this.isLicence,
    this.asked = true,
    this.added = false,
    this.rejected = false,
    this.expired = false,
    this.documentId,
  });

  final String typeCode;
  final String titleKey;
  final String hintKey;
  final bool isLicence;

  /// A type the admin hides or makes optional for this country is not asked on the screen.
  final bool asked;

  /// A file is deposited and not refused (waiting for review or approved), and not expired.
  final bool added;
  final bool rejected;
  final bool expired;
  final int? documentId;
}

/// The two lines, in order: [typeCode of the KYC engine, text keys].
const List<BookingKycRow> bookingKycRows = [
  BookingKycRow(
      typeCode: 'driving_licence',
      titleKey: 'bk_kyc_driving_licence',
      hintKey: 'bk_kyc_driving_licence_hint',
      isLicence: true),
  BookingKycRow(
      typeCode: 'national_id',
      titleKey: 'bk_kyc_identity',
      hintKey: 'bk_kyc_identity_hint',
      isLicence: false),
];

bool _isAdded(KycRequirementInfo? item) {
  final document = item?.document;
  if (document == null) return false;
  return (document.status == 'submitted' || document.status == 'approved') && item!.displayStatus != 'expired';
}

/// Model of the screen built from getMyKyc("renter").
class BookingKycModel {
  const BookingKycModel({this.state, this.rows = const []});

  final String? state;
  final List<BookingKycRow> rows;

  /// Validated KYC: the screen is skipped and the payment banner hidden.
  bool get validated => state == 'validated';

  /// Every asked document is deposited.
  bool get allAdded => rows.every((row) => row.added);

  /// Both documents deposited, GOZY still has to validate them.
  bool get awaitingValidation => allAdded && state == 'pending';

  /// "Continue" is enabled ONLY once the KYC is validated (as on the Web).
  bool get canContinue => validated;

  /// Rows shown on the screen.
  List<BookingKycRow> get askedRows => rows.where((row) => row.asked).toList();

  /// Ids of the deposited documents: one notice to GOZY per set of documents.
  String get documentsSignature {
    final ids = rows.map((row) => row.documentId).whereType<int>().toList()..sort();
    return ids.join(',');
  }

  static BookingKycModel fromOverview(KycOverview kyc) {
    final rows = bookingKycRows.map((row) {
      KycRequirementInfo? item;
      for (final requirement in kyc.requirements) {
        if (requirement.typeCode == row.typeCode) {
          item = requirement;
          break;
        }
      }
      final document = item?.document;
      final rejected = document?.status == 'rejected';
      final expired = item?.displayStatus == 'expired' || document?.effectiveStatus == 'expired';
      final asked = item == null ? true : item.requirement == 'required';
      return BookingKycRow(
        typeCode: row.typeCode,
        titleKey: row.titleKey,
        hintKey: row.hintKey,
        isLicence: row.isLicence,
        asked: asked,
        added: !asked || _isAdded(item),
        rejected: rejected,
        expired: expired,
        documentId: document?.id,
      );
    }).toList();
    return BookingKycModel(state: kyc.state?.state, rows: rows);
  }
}

/// Text key of the hint under a row (refused, expired, or the normal hint).
String bookingKycRowHintKey(BookingKycRow row) {
  if (row.rejected) return 'bk_kyc_rejected';
  if (row.expired) return 'bk_kyc_expired';
  return row.hintKey;
}

/// Calendar day `YYYY-MM-DD` (local calendar, as the dates picked on the car page).
String bookingDay(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

final RegExp _dayPattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
final RegExp _timePattern = RegExp(r'^[0-9]{1,2}([:.][0-9]{2})?( ?[AaPp][Mm])?$');

DateTime? parseBookingDay(String? value) {
  if (value == null || !_dayPattern.hasMatch(value)) return null;
  final parts = value.split('-').map(int.parse).toList();
  final date = DateTime(parts[0], parts[1], parts[2]);
  // Rejects 2026-02-31 and friends.
  if (date.year != parts[0] || date.month != parts[1] || date.day != parts[2]) return null;
  return date;
}

/// Booking kept while the KYC is checked (14 days, as on the Web). Nothing sensitive: a vehicle id,
/// two days, two times and option ids. Never a delivery location, a name or a document.
class PendingBooking {
  const PendingBooking({
    required this.listId,
    this.startDate,
    this.endDate,
    this.startTime,
    this.endTime,
    this.optionIds = const [],
    this.savedAt,
  });

  static const String storageKey = 'gozyPendingBooking';
  static const int keptDays = 14;

  final int listId;

  /// `YYYY-MM-DD`.
  final String? startDate;
  final String? endDate;

  /// Times as picked on the car page (e.g. `10:00 AM`).
  final String? startTime;
  final String? endTime;
  final List<int> optionIds;
  final int? savedAt;

  bool get hasDates => parseBookingDay(startDate) != null && parseBookingDay(endDate) != null;

  /// Builds the record from the booking in progress, keeping only clean values.
  static PendingBooking? of({
    required Object? listId,
    List<DateTime> dates = const [],
    String? startTime,
    String? endTime,
    Iterable<int> optionIds = const [],
  }) {
    final id = listId is int ? listId : int.tryParse('$listId');
    if (id == null || id <= 0) return null;
    final start = dates.isEmpty ? null : bookingDay(dates.first);
    final end = dates.isEmpty ? null : bookingDay(dates.last);
    String? time(String? value) {
      final text = (value ?? '').trim();
      return _timePattern.hasMatch(text) ? text : null;
    }

    return PendingBooking(
      listId: id,
      startDate: start,
      endDate: end,
      startTime: time(startTime),
      endTime: time(endTime),
      optionIds: optionIds.where((value) => value > 0).toSet().toList()..sort(),
    );
  }

  String encode({DateTime? now}) => jsonEncode({
        'listId': listId,
        if (startDate != null) 'startDate': startDate,
        if (endDate != null) 'endDate': endDate,
        if (startTime != null) 'startTime': startTime,
        if (endTime != null) 'endTime': endTime,
        if (optionIds.isNotEmpty) 'options': optionIds,
        'at': (now ?? DateTime.now()).millisecondsSinceEpoch,
      });

  /// The kept booking, or null when it is missing, malformed or older than 14 days.
  static PendingBooking? decode(String? raw, {DateTime? now}) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final value = jsonDecode(raw);
      if (value is! Map) return null;
      final id = value['listId'];
      final at = value['at'];
      if (id is! int || id <= 0 || at is! int) return null;
      final age = (now ?? DateTime.now()).millisecondsSinceEpoch - at;
      if (age < 0 || age > keptDays * Duration.millisecondsPerDay) return null;
      String? day(Object? text) => parseBookingDay(text is String ? text : null) == null ? null : text as String;
      String? time(Object? text) => text is String && _timePattern.hasMatch(text) ? text : null;
      final options = value['options'];
      return PendingBooking(
        listId: id,
        startDate: day(value['startDate']),
        endDate: day(value['endDate']),
        startTime: time(value['startTime']),
        endTime: time(value['endTime']),
        optionIds: options is List ? options.whereType<int>().where((v) => v > 0).toList() : const [],
        savedAt: at,
      );
    } catch (_) {
      return null;
    }
  }

  /// Dates to offer again: none when the start is already past (the car page opens without dates).
  List<DateTime> datesToResume({DateTime? today}) {
    final start = parseBookingDay(startDate);
    final end = parseBookingDay(endDate);
    if (start == null || end == null || end.isBefore(start)) return const [];
    final now = today ?? DateTime.now();
    if (start.isBefore(DateTime(now.year, now.month, now.day))) return const [];
    final days = <DateTime>[];
    for (var day = start; !day.isAfter(end); day = DateTime(day.year, day.month, day.day + 1)) {
      days.add(day);
    }
    return days;
  }
}

/// Reads the "Resume my booking" address sent by the server in the e-mail / push of validation
/// (`notifyContent.resumePath`, a Web path such as `/cars/my-car-12?startdate=2026-12-01&enddate=2026-12-03`).
/// Returns the vehicle and the days, or null when the path is not a booking of this site.
PendingBooking? pendingBookingFromResumePath(String? path) {
  final text = (path ?? '').trim();
  final match = RegExp(r'^/(?:cars|book)/(?:[A-Za-z0-9_-]*-)?([0-9]+)(?:\?([A-Za-z0-9=&,%._:-]*))?$').firstMatch(text);
  if (match == null) return null;
  final id = int.tryParse(match.group(1)!);
  if (id == null || id <= 0) return null;
  final query = <String, String>{};
  for (final part in (match.group(2) ?? '').split('&')) {
    final index = part.indexOf('=');
    if (index > 0) query[part.substring(0, index)] = Uri.decodeComponent(part.substring(index + 1));
  }
  final options = (query['options'] ?? '')
      .split(',')
      .map(int.tryParse)
      .whereType<int>()
      .where((value) => value > 0)
      .toList();
  return PendingBooking(
    listId: id,
    startDate: parseBookingDay(query['startdate']) == null ? null : query['startdate'],
    endDate: parseBookingDay(query['enddate']) == null ? null : query['enddate'],
    optionIds: options,
  );
}

/// Booking to resume: the one kept on this phone when it is the same vehicle (it also has the
/// times and options), otherwise the one of the link.
PendingBooking? pickBookingToResume({PendingBooking? kept, PendingBooking? fromLink}) {
  if (fromLink == null) return kept;
  if (kept != null && kept.listId == fromLink.listId) return kept;
  return fromLink;
}

/// Sends `notifyKycPendingBooking` once per set of documents (the server de-duplicates too).
class KycPendingNotifier {
  KycPendingNotifier(this._send, {Set<String>? sent}) : _sent = sent ?? <String>{};

  final Future<void> Function(int listId, String? startDate, String? endDate) _send;

  /// Sets of documents already signalled (shared for the whole app session).
  final Set<String> _sent;

  /// Sends the notice when both documents are deposited and waiting. Failures are ignored.
  Future<bool> maybeNotify(BookingKycModel model, PendingBooking? booking) async {
    if (booking == null || !model.awaitingValidation) return false;
    final key = model.documentsSignature;
    if (_sent.contains(key)) return false;
    _sent.add(key);
    try {
      await _send(booking.listId, booking.startDate, booking.endDate);
    } catch (_) {
      // Ignored: the admin still sees the documents in the queue.
    }
    return true;
  }
}
