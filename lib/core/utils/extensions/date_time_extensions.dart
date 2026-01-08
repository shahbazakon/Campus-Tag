import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String format(String pattern) => DateFormat(pattern).format(this);

  String get timeAgo {
    final diff = DateTime.now().difference(this);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} minutes ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return format('dd/MM/yyyy');
  }

  bool get isToday => _isSameDay(DateTime.now());
  bool get isYesterday =>
      _isSameDay(DateTime.now().subtract(const Duration(days: 1)));
  bool get isTomorrow =>
      _isSameDay(DateTime.now().add(const Duration(days: 1)));

  bool isSameDay(DateTime other) => _isSameDay(other);

  DateTime get startOfDay => DateTime(year, month, day);
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  bool _isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}
