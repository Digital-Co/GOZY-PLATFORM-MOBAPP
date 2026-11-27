import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/localized_date_time.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Columns of the date of birth chooser of the profile, in the order of the language:
/// French (and any day-first language) day / month / year, English month / day / year.
List<String> birthDateColumns(String locale) {
  final pattern = DateFormat.yMd(locale).pattern ?? '';
  final order = <String>[];
  for (final match in RegExp('[yMd]').allMatches(pattern)) {
    final column = switch (match.group(0)) { 'y' => 'year', 'M' => 'month', _ => 'day' };
    if (!order.contains(column)) order.add(column);
  }
  return order.length == 3 ? order : const ['day', 'month', 'year'];
}

/// Month names written in full in the language of the user (janvier, juin, juillet... / January...).
List<String> birthMonthNames(String locale) {
  final format = DateFormat.MMMM(locale);
  return [for (var m = 1; m <= 12; m++) format.format(DateTime(2000, m, 1))];
}

int _daysIn(int year, int month) => DateTime(year, month + 1, 0).day;

/// Day built from the three columns, the day kept inside the month and the result inside [first]..[last].
DateTime birthDateFrom({required int year, required int month, required int day, required DateTime first, required DateTime last}) {
  final safeDay = day.clamp(1, _daysIn(year, month));
  final value = DateTime(year, month, safeDay);
  if (value.isBefore(first)) return first;
  if (value.isAfter(last)) return last;
  return value;
}

/// Text of a chosen date of birth on the profile: numbers in the order of the language
/// (fr 23/11/2000, en 11/23/2000).
String profileBirthDateText(DateTime value, String locale) => LocalizedDateTime.shortDate(value, locale);

/// Opens the date of birth chooser (three wheels, month in letters). Resolves with the chosen day, or null.
Future<DateTime?> showProfileBirthDatePicker({
  required BuildContext context,
  required DateTime initial,
  required DateTime first,
  required DateTime last,
  required String title,
  required String confirmLabel,
  required String cancelLabel,
}) {
  final locale = (Get.locale ?? const Locale('en')).toLanguageTag();
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: ProfileBirthDateWheels(
        locale: locale,
        initial: initial,
        first: first,
        last: last,
        title: title,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        onDone: (value) => Navigator.of(sheet).pop(value),
      ),
    ),
  );
}

class ProfileBirthDateWheels extends StatefulWidget {
  const ProfileBirthDateWheels({
    super.key,
    required this.locale,
    required this.initial,
    required this.first,
    required this.last,
    required this.title,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.onDone,
  });

  final String locale;
  final DateTime initial;
  final DateTime first;
  final DateTime last;
  final String title;
  final String confirmLabel;
  final String cancelLabel;
  final ValueChanged<DateTime?> onDone;

  @override
  State<ProfileBirthDateWheels> createState() => _ProfileBirthDateWheelsState();
}

class _ProfileBirthDateWheelsState extends State<ProfileBirthDateWheels> {
  late int _year = _start.year;
  late int _month = _start.month;
  late int _day = _start.day;

  DateTime get _start => birthDateFrom(
        year: widget.initial.year,
        month: widget.initial.month,
        day: widget.initial.day,
        first: widget.first,
        last: widget.last,
      );

  @override
  Widget build(BuildContext context) {
    final months = birthMonthNames(widget.locale);
    final years = [for (var y = widget.last.year; y >= widget.first.year; y--) y];
    final days = _daysIn(_year, _month);
    Widget wheel(String column) {
      switch (column) {
        case 'year':
          return _Wheel(
            key: const ValueKey('birth-wheel-year'),
            labels: [for (final y in years) '$y'],
            selected: years.indexOf(_year),
            onSelected: (i) => setState(() => _year = years[i]),
          );
        case 'month':
          return _Wheel(
            key: const ValueKey('birth-wheel-month'),
            labels: months,
            selected: _month - 1,
            onSelected: (i) => setState(() => _month = i + 1),
          );
        default:
          return _Wheel(
            key: const ValueKey('birth-wheel-day'),
            labels: [for (var d = 1; d <= days; d++) d.toString().padLeft(2, '0')],
            selected: (_day.clamp(1, days)) - 1,
            onSelected: (i) => setState(() => _day = i + 1),
          );
      }
    }

    final columns = birthDateColumns(widget.locale);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(widget.title, style: orpStyle(16, AppFont.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: Row(children: [
            for (final column in columns) Expanded(flex: column == 'month' ? 3 : 2, child: wheel(column)),
          ]),
        ),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          TextButton(key: const ValueKey('birth-cancel'), onPressed: () => widget.onDone(null), child: Text(widget.cancelLabel)),
          const SizedBox(width: 8),
          FilledButton(
            key: const ValueKey('birth-confirm'),
            onPressed: () => widget.onDone(
              birthDateFrom(year: _year, month: _month, day: _day, first: widget.first, last: widget.last),
            ),
            child: Text(widget.confirmLabel),
          ),
        ]),
      ]),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({super.key, required this.labels, required this.selected, required this.onSelected});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return CupertinoPicker(
      key: ValueKey('$key-${labels.length}'),
      scrollController: FixedExtentScrollController(initialItem: selected < 0 ? 0 : selected),
      itemExtent: 36,
      onSelectedItemChanged: onSelected,
      children: [
        for (final label in labels)
          Center(child: Text(label, overflow: TextOverflow.ellipsis, style: orpStyle(15, AppFont.regular))),
      ],
    );
  }
}
