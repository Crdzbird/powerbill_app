import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';

class FontCubit extends Cubit<FontEnum> {
  FontCubit(LocalFontDatasource localFontDatasource)
    : _localFontDatasource = localFontDatasource,
      super(localFontDatasource.localFont);
  final LocalFontDatasource _localFontDatasource;

  void init() => emit(_localFontDatasource.localFont);

  Future<void> changeFont(String? font) async {
    if (font == null || font.isEmpty) return;
    await _localFontDatasource.change(font);
    emit(_localFontDatasource.localFont);
  }
}
