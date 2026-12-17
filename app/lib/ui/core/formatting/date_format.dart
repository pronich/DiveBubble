import 'package:intl/intl.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];
const _fullMonths = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

/// e.g. "Sat, Jul 18" — kept dependency-free, no `intl` needed for one label.
String formatShortDate(DateTime dateTime) {
  final local = dateTime.toLocal();
  return '${_weekdays[local.weekday - 1]}, ${_months[local.month - 1]} ${local.day}';
}

/// e.g. "Sat, Jul 18, 2026" — for contexts like Dive Log, which can span many years, where the year isn't obvious from context.
String formatShortDateWithYear(DateTime dateTime) {
  final local = dateTime.toLocal();
  return '${formatShortDate(local)}, ${local.year}';
}

/// e.g. "09:30" (24h) — same dependency-free approach as formatShortDate.
String formatTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  return '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}

/// e.g. "July 15" or "December 27, 2025" — deliberately no "Today"/"Yesterday" special-casing since the reference chat UI this matches always shows the real date.
String formatChatDateSeparator(DateTime dateTime) {
  final local = dateTime.toLocal();
  final now = DateTime.now();
  final month = _fullMonths[local.month - 1];
  if (local.year == now.year) return '$month ${local.day}';
  return '$month ${local.day}, ${local.year}';
}

/// e.g. "August 2026" — the calendar picker's month header.
String formatMonthYear(DateTime dateTime) => '${_fullMonths[dateTime.month - 1]} ${dateTime.year}';

/// Collapses to a single date when [end] is null or the same calendar day as [start].
String formatDateRange(DateTime start, DateTime? end) {
  if (end == null) return formatShortDate(start);
  final s = start.toLocal();
  final e = end.toLocal();
  if (s.year == e.year && s.month == e.month && s.day == e.day) {
    return formatShortDate(start);
  }
  return '${formatShortDate(start)} – ${formatShortDate(end)}';
}

/// Takes a wall-clock time (see DiveLogEntry.localTime), so nothing is shifted here.
/// e.g. "14 нояб. 2026" or "Nov 14, 2026" in the app's language; Russian's trailing "г." is dropped as noise in a list.
String formatDiveDate(DateTime dateTime, String locale) =>
    _withoutYearMark(DateFormat.yMMMd(locale).format(dateTime));

/// At most one decimal, with the language's own separator: "32,4" or "32".
String formatDecimal(double value, String locale) => NumberFormat('0.#', locale).format(value);

/// e.g. "Ноябрь 2026", capitalised because it stands alone as a section heading.
String formatDiveMonth(DateTime dateTime, String locale) {
  final text = _withoutYearMark(DateFormat.yMMMM(locale).format(dateTime));
  return text[0].toUpperCase() + text.substring(1);
}

String _withoutYearMark(String text) => text.replaceFirst(RegExp(r'\sг\.$'), '');
