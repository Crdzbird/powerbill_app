import 'dart:async';

import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:material_ui/material_ui.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit(LanguageLocalizationDatasource languageLocalizationDatasource)
    : _languageLocalizationDatasource = languageLocalizationDatasource,
      super(languageLocalizationDatasource.language.toLocale);
  final LanguageLocalizationDatasource _languageLocalizationDatasource;

  void getLanguage() => emit(Locale(_languageLocalizationDatasource.language));

  LocalizationEnum get localeEnum =>
      LocalizationEnum.completeId(_languageLocalizationDatasource.language);

  void listenLanguage() =>
      _languageStream = _languageLocalizationDatasource.languageStream.listen(
        (localeCode) => emit(
          localeCode == null
              ? Locale(LocalizationEnum.spain.locale.$1)
              : localeCode.toLocale,
        ),
      );

  late final StreamSubscription<String?>? _languageStream;

  void initLanguage(String localeCode) {
    if (_languageLocalizationDatasource.language.isNotEmpty) {
      return emit(_languageLocalizationDatasource.language.toLocale);
    }
    emit(Locale(localeCode));
  }

  Future<void> changeLanguage(String localeCode) async {
    await _languageLocalizationDatasource.change(localeCode);
    emit(localeCode.toLocale);
  }

  @override
  Future<void> close() async {
    // Awaited so a late event cannot arrive after the cubit closes.
    await _languageStream?.cancel();
    return await super.close();
  }
}
