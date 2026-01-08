import 'package:intl/intl.dart';

/// Common DateTime helpers. All methods are pure and side-effect free.
class DateTimeUtils {
  DateTimeUtils._();

  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(date);
  }

  static DateTime? parseDate(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (_) {
      return null;
    }
  }

  static String formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} minutes ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return formatDate(date);
  }

  static List<DateTime> getDateRange(DateTime start, DateTime end) {
    final days = end.difference(start).inDays;
    return List<DateTime>.generate(
      days + 1,
      (i) => DateTime(start.year, start.month, start.day + i),
    );
  }

  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }

  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return yesterday.year == date.year &&
        yesterday.month == date.month &&
        yesterday.day == date.day;
  }

  static List<DateTime> getWeekDates(DateTime date) {
    final start = date.subtract(Duration(days: date.weekday - 1));
    return List<DateTime>.generate(
      7,
      (i) => DateTime(start.year, start.month, start.day + i),
    );
  }

  static List<DateTime> getMonthDates(DateTime date) {
    final first = DateTime(date.year, date.month, 1);
    final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
    return List<DateTime>.generate(
      daysInMonth,
      (i) => DateTime(first.year, first.month, i + 1),
    );
  }

  static String formatDateForApi(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date.toUtc());
  }

  static DateTime? parseDateFromApi(String dateStr) {
    try {
      return DateFormat('yyyy-MM-dd').parseUtc(dateStr).toLocal();
    } catch (_) {
      return null;
    }
  }
}
