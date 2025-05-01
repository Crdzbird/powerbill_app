import 'package:local_powerbill/local_powerbill.dart';

extension PowerbillListEntityExtension on List<PowerbillEntity> {
  List<PowerbillEntity> filterAboveMean() {
    if (isEmpty) return [];
    final totalAmount = fold<double>(0, (sum, pb) => sum + pb.amount);
    final meanAmount = totalAmount / length;
    return where((bill) => bill.amount > meanAmount).toList();
  }

  bool isStart(DateTime date) {
    if (isEmpty) return false;
    return any((bill) {
      final diff = bill.start.difference(date);
      return diff.inHours == 0 && diff.inMinutes.abs() <= 15;
    });
  }
}
