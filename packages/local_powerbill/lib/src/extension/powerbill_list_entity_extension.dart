import 'package:extensive_extensions/extensive_extensions.dart';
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

  List<PowerbillEntity> transformTimes() {
    if (isEmpty) return [];
    return map(
      (bill) => bill.copyWith(
        start: bill.start.toLocale(isUtc: true),
        end: bill.end.toLocale(isUtc: true),
      ),
    ).toList();
  }

  List<PowerbillEntity> sortByStartAndEnd() {
    if (isEmpty) return [];
    final sorted = [...this]..sort((a, b) {
      final startDiff = a.start.compareTo(b.start);
      if (startDiff != 0) return startDiff;
      return a.end.compareTo(b.end);
    });
    return sorted;
  }

  List<PowerbillEntity> sortByStart() {
    if (isEmpty) return [];
    final sorted = [...this]..sort((a, b) => a.start.compareTo(b.start));
    return sorted;
  }

  double calculateTotalAmount() {
    if (isEmpty) return 0;
    return fold<double>(0, (sum, bill) => sum + bill.amount);
  }

  double calculateTotalIvaAmount() {
    if (isEmpty) return 0;
    return fold<double>(0, (sum, bill) => sum + bill.ivaAmount);
  }

  double get highestAmount {
    if (isEmpty) return 0;
    return reduce((a, b) => a.amount > b.amount ? a : b).amount;
  }

  double get lowestAmount {
    if (isEmpty) return 0;
    return reduce((a, b) => a.amount < b.amount ? a : b).amount;
  }

  double get highestIvaAmount {
    if (isEmpty) return 0;
    return reduce((a, b) => a.ivaAmount > b.ivaAmount ? a : b).ivaAmount;
  }

  double get lowestIvaAmount {
    if (isEmpty) return 0;
    return reduce((a, b) => a.ivaAmount < b.ivaAmount ? a : b).ivaAmount;
  }

  double maxTime() {
    if (isEmpty) return 0;
    final max =
        map(
          (bill) => bill.start.hour,
        ).reduce((a, b) => a > b ? a : b).toDouble();
    return max == 23 ? 24 : max;
  }

  double minTime() {
    if (isEmpty) return 0;
    return map(
      (bill) => bill.start.hour,
    ).reduce((a, b) => a < b ? a : b).toDouble();
  }
}
