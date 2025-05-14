extension DoubleExtension on double {
  /// Converts a [double] to a [String] with the specified number of decimal places.
  /// The [decimalPlaces] parameter specifies the number of decimal places to keep.
  /// The default value is 2.
  DateTime toHour() {
    final hours = this ~/ 1;
    final minutes = ((this - hours) * 60).round();
    return DateTime(0, 0, 0, hours, minutes);
  }

  num get normalize => clamp(0.0, 1.0);

  double interpolate(double simulatedValue, double factor) =>
      this * (1 - factor) + simulatedValue * factor;
}
