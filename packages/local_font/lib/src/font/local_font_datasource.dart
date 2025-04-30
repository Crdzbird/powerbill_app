import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_font/src/enum/font_enum.dart';
import 'package:local_preferences/local_preferences.dart';

part 'local_font.dart';

sealed class LocalFontDatasource {
  Future<void> change(String font);
  FontEnum get localFont;
  Stream<FontEnum?> get localFontStream;
}
