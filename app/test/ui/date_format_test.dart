import 'package:divebubble/ui/core/formatting/date_format.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(initializeDateFormatting);
  final date = DateTime(2026, 11, 14, 12);

  test('dive dates follow the app language', () {
    expect(formatDiveDate(date, 'ru'), '14 нояб. 2026');
    expect(formatDiveDate(date, 'en'), 'Nov 14, 2026');
    expect(formatDiveMonth(date, 'ru'), 'Ноябрь 2026');
    expect(formatDiveMonth(date, 'da'), 'November 2026');
  });
}
