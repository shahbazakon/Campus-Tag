/// String utilities kept pure and reusable.
class StringUtils {
  StringUtils._();

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String capitalizeEachWord(String text) {
    return text.split(' ').map(capitalize).join(' ');
  }

  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}…';
  }

  static String removeExtraSpaces(String text) {
    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static bool isNullOrEmpty(String? text) => text == null || text.isEmpty;

  static String getInitials(String name, {int count = 2}) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    final initials = parts.take(count).map((p) => p[0].toUpperCase()).join();
    return initials;
  }

  static String formatPhoneNumber(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    return digits;
  }

  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    final user = parts.first;
    if (user.length <= 2) return '***@${parts[1]}';
    final masked = '${user.substring(0, 2)}***';
    return '$masked@${parts[1]}';
  }
}
