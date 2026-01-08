import '../constants/app_constants.dart';

/// Collection of pure validation helpers. Return `null` when valid, error message when invalid.
class Validators {
  Validators._();

  // String validations
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!AppConstants.emailRegex.hasMatch(value))
      return 'Please enter a valid email';
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    if (!AppConstants.phoneRegex.hasMatch(value))
      return 'Please enter a valid phone number';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Name is required';
    if (value.trim().length < AppConstants.nameMinLength) {
      return 'Name must be at least ${AppConstants.nameMinLength} characters';
    }
    if (value.trim().length > AppConstants.nameMaxLength) {
      return 'Name must be at most ${AppConstants.nameMaxLength} characters';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) return '$fieldName is required';
    return null;
  }

  static String? validateMinLength(String? value, int minLength) {
    if (value == null || value.length < minLength) {
      return 'Must be at least $minLength characters';
    }
    return null;
  }

  static String? validateMaxLength(String? value, int maxLength) {
    if (value != null && value.length > maxLength) {
      return 'Must be at most $maxLength characters';
    }
    return null;
  }

  // Number validations
  static String? validatePercentage(String? value) {
    if (value == null || value.isEmpty) return 'Percentage is required';
    final parsed = double.tryParse(value);
    if (parsed == null || parsed < 0 || parsed > 100)
      return 'Enter a value between 0 and 100';
    return null;
  }

  static String? validatePositiveNumber(String? value) {
    if (value == null || value.isEmpty) return 'Value is required';
    final parsed = double.tryParse(value);
    if (parsed == null || parsed <= 0) return 'Enter a positive number';
    return null;
  }

  static String? validateIntegerRange(String? value, int min, int max) {
    if (value == null || value.isEmpty) return 'Value is required';
    final parsed = int.tryParse(value);
    if (parsed == null) return 'Enter a valid integer';
    if (parsed < min || parsed > max)
      return 'Value must be between $min and $max';
    return null;
  }

  // Date validations
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) return 'Date is required';
    try {
      DateTime.parse(value);
      return null;
    } catch (_) {
      return 'Enter a valid date';
    }
  }

  static String? validateDateRange(DateTime? date, DateTime min, DateTime max) {
    if (date == null) return 'Date is required';
    if (date.isBefore(min) || date.isAfter(max)) {
      return 'Date must be between ${min.toLocal()} and ${max.toLocal()}';
    }
    return null;
  }

  // Custom validations
  static String? validateStudentId(String? value) {
    if (value == null || value.isEmpty) return 'Student ID is required';
    if (!AppConstants.studentIdRegex.hasMatch(value))
      return 'Invalid student ID format';
    return null;
  }

  static String? validateRollNumber(String? value) {
    if (value == null || value.isEmpty) return 'Roll number is required';
    if (!AppConstants.rollNumberRegex.hasMatch(value))
      return 'Invalid roll number';
    return null;
  }
}
