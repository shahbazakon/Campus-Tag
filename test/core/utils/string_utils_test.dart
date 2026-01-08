import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_app/core/utils/string_utils.dart';

void main() {
  test('capitalize capitalizes first letter', () {
    expect(StringUtils.capitalize('hello'), 'Hello');
  });

  test('capitalizeEachWord capitalizes all words', () {
    expect(StringUtils.capitalizeEachWord('hello world'), 'Hello World');
  });

  test('truncate shortens long strings', () {
    expect(StringUtils.truncate('hello', 3), 'hel…');
  });

  test('removeExtraSpaces trims and condenses spaces', () {
    expect(StringUtils.removeExtraSpaces('  a   b  '), 'a b');
  });

  test('isNullOrEmpty detects null or empty', () {
    expect(StringUtils.isNullOrEmpty(null), isTrue);
    expect(StringUtils.isNullOrEmpty(''), isTrue);
    expect(StringUtils.isNullOrEmpty('data'), isFalse);
  });

  test('getInitials returns initials', () {
    expect(StringUtils.getInitials('John Doe'), 'JD');
  });

  test('maskEmail hides username', () {
    expect(StringUtils.maskEmail('user@example.com'), 'us***@example.com');
  });
}
