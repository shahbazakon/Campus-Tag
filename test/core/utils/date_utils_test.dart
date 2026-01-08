import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_app/core/utils/date_utils.dart';

void main() {
  test('formatDate formats correctly', () {
    final date = DateTime(2023, 5, 1);
    expect(DateTimeUtils.formatDate(date), '01/05/2023');
  });

  test('parseDate handles valid and invalid', () {
    expect(DateTimeUtils.parseDate('2023-05-01')!.year, 2023);
    expect(DateTimeUtils.parseDate('invalid'), isNull);
  });

  test('formatTimeAgo returns human friendly string', () {
    final now = DateTime.now();
    expect(
      DateTimeUtils.formatTimeAgo(now.subtract(const Duration(seconds: 10))),
      'Just now',
    );
  });

  test('getDateRange returns inclusive dates', () {
    final start = DateTime(2023, 1, 1);
    final end = DateTime(2023, 1, 3);
    final range = DateTimeUtils.getDateRange(start, end);
    expect(range.length, 3);
  });

  test('isToday and isYesterday detect correctly', () {
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    expect(DateTimeUtils.isToday(today), isTrue);
    expect(DateTimeUtils.isYesterday(yesterday), isTrue);
  });

  test('formatDateForApi and parseDateFromApi round trip', () {
    final now = DateTime.now();
    final formatted = DateTimeUtils.formatDateForApi(now);
    final parsed = DateTimeUtils.parseDateFromApi(formatted);
    expect(parsed, isNotNull);
  });
}
