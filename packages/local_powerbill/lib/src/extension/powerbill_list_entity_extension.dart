import 'package:local_powerbill/local_powerbill.dart';

extension PowerbillListEntityExtension on List<PowerbillEntity> {
  double calculateAverageAmount() {
    if (isEmpty) return 0;
    final totalAmount = fold<double>(0, (sum, bill) => sum + bill.amount);
    return totalAmount / length;
  }

  List<PowerbillEntity> filterAboveAverage() {
    if (isEmpty) return [];
    final average = calculateAverageAmount();
    return where((bill) => bill.amount > average).toList();
  }

  bool isStart(DateTime date) {
    if (isEmpty) return false;
    return any((bill) {
      final diff = bill.start.difference(date);
      return diff.inHours == 0 && diff.inMinutes.abs() <= 15;
    });
  }
}
