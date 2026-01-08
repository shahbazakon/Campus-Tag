extension StringExtensions on String {
  bool get isValidEmail =>
      RegExp(r'^[\w\.-]+@[\w\.-]+\.[A-Za-z]{2,}$').hasMatch(this);
  bool get isValidPhone => RegExp(r'^\+?[0-9]{7,15}$').hasMatch(this);
  String get capitalized =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  String get titleCase => split(' ').map((word) => word.capitalized).join(' ');
  String? get nullIfEmpty => isEmpty ? null : this;

  int? toIntOrNull() => int.tryParse(this);
  double? toDoubleOrNull() => double.tryParse(this);
  DateTime? toDateTimeOrNull() => DateTime.tryParse(this);
}
