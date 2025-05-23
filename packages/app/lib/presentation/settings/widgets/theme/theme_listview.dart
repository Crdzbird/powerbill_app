import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/theme_enum_extension.dart';
import 'package:app/presentation/widgets/platform_tile.dart';
import 'package:flutter/material.dart';
import 'package:local_theme/local_theme.dart';

class ThemeListView extends StatefulWidget {
  const ThemeListView({
    super.key,
    List<ThemeEnum> themes = const [],
    ThemeEnum? selectedTheme,
    ValueSetter<ThemeEnum>? onThemeSelected,
  }) : _themes = themes,
       _selectedTheme = selectedTheme,
       _onThemeSelected = onThemeSelected;
  final List<ThemeEnum> _themes;
  final ThemeEnum? _selectedTheme;
  final ValueSetter<ThemeEnum>? _onThemeSelected;

  @override
  State<ThemeListView> createState() => _ThemeListViewState();
}

class _ThemeListViewState extends State<ThemeListView> {
  int selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    if (widget._selectedTheme != null) {
      selectedIndex = widget._themes.indexOf(widget._selectedTheme!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: widget._themes.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (sContext, index) {
        return PlatformTile(
          title: Text(
            widget._themes[index].toIntl(sContext),
            style: context.textTheme.titleMedium,
          ),
          trailing:
              selectedIndex == index
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
          onTap: () {
            setState(() => selectedIndex = index);
            widget._onThemeSelected?.call(widget._themes[index]);
          },
        );
      },
    );
  }
}
