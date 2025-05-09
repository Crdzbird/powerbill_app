import 'package:local_language/local_language.dart';

extension LocalizationEnumListExtension on List<LocalizationEnum> {
  List<LocalizationEnum> get noDuplicates => toSet().toList();
}
