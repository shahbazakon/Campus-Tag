import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_app/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('validateEmail returns null for valid email', () {
      expect(Validators.validateEmail('test@example.com'), isNull);
    });

    test('validateEmail returns error for invalid email', () {
      expect(Validators.validateEmail('invalid'), isNotNull);
    });

    test('validatePhone validates digits', () {
      expect(Validators.validatePhone('+1234567890'), isNull);
      expect(Validators.validatePhone('abc'), isNotNull);
    });

    test('validateName enforces length', () {
      expect(Validators.validateName('A'), isNotNull);
      expect(Validators.validateName('Valid Name'), isNull);
    });

    test('validatePercentage enforces range', () {
      expect(Validators.validatePercentage('50'), isNull);
      expect(Validators.validatePercentage('150'), isNotNull);
    });

    test('validateIntegerRange ensures bounds', () {
      expect(Validators.validateIntegerRange('5', 1, 10), isNull);
      expect(Validators.validateIntegerRange('20', 1, 10), isNotNull);
    });

    test('validateStudentId enforces pattern', () {
      expect(Validators.validateStudentId('ABC123'), isNull);
      expect(Validators.validateStudentId('bad'), isNotNull);
    });
  });
}
