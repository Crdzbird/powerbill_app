import 'package:local_preferences/local_preferences.dart';

part 'language_localization.dart';

sealed class LanguageLocalizationDatasource {
  Future<void> change(String locale);
  String get language;
  Stream<String?> get languageStream;
}
