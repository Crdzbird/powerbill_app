import 'package:local_font/local_font.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class FontListView extends StatefulWidget {
  const FontListView({
    super.key,
    this._fonts = const [],
    this._selectedFont,
    this._onFontSelected,
  });
  final List<FontEnum> _fonts;
  final FontEnum? _selectedFont;
  final ValueSetter<FontEnum>? _onFontSelected;

  @override
  State<FontListView> createState() => _FontListViewState();
}

class _FontListViewState extends State<FontListView> {
  int selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    if (widget._selectedFont != null) {
      selectedIndex = widget._fonts.indexOf(widget._selectedFont!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: widget._fonts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (sContext, index) {
        return PlatformTile(
          title: Text(
            widget._fonts[index].font,
            style: context.textTheme.titleMedium?.copyWith(
              fontFamily: widget._fonts[index].font,
            ),
          ),
          trailing: selectedIndex == index
              ? const Icon(Icons.check)
              : const SizedBox.shrink(),
          onTap: () {
            setState(() => selectedIndex = index);
            widget._onFontSelected?.call(widget._fonts[index]);
          },
        );
      },
    );
  }
}
