extension StringNullExtension on String? {
  double get parseToDouble {
    if (this == null || this!.isEmpty) return 0;
    return double.tryParse(this!) ?? 0.0;
  }
}
