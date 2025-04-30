import 'package:flutter/material.dart';
import 'package:local_font/local_font.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class FontListView extends StatefulWidget {
  const FontListView({
    super.key,
    List<FontEnum> fonts = const [],
    FontEnum? selectedFont,
    ValueSetter<FontEnum>? onFontSelected,
  }) : _fonts = fonts,
       _selectedFont = selectedFont,
       _onFontSelected = onFontSelected;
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
            style: context.textTheme.titleMedium,
          ),
          trailing:
              selectedIndex == index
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
