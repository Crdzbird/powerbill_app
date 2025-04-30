import 'package:flutter/material.dart';
import 'package:local_language/local_language.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/localization_enum_extension.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class LanguageListViewWidget extends StatefulWidget {
  const LanguageListViewWidget({
    super.key,
    List<LocalizationEnum> languages = const [],
    LocalizationEnum? selectedLanguage,
    ValueSetter<LocalizationEnum>? onLanguageSelected,
  }) : _languages = languages,
       _selectedLanguage = selectedLanguage,
       _onLanguageSelected = onLanguageSelected;
  final List<LocalizationEnum> _languages;
  final LocalizationEnum? _selectedLanguage;
  final ValueSetter<LocalizationEnum>? _onLanguageSelected;

  @override
  State<LanguageListViewWidget> createState() => _LanguageListViewWidgetState();
}

class _LanguageListViewWidgetState extends State<LanguageListViewWidget> {
  int selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    if (widget._selectedLanguage != null) {
      selectedIndex = widget._languages.indexOf(widget._selectedLanguage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: widget._languages.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (sContext, index) {
        return PlatformTile(
          leading: Text(
            widget._languages[index].locale.$2,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          title: Text(
            widget._languages[index].toIntl(sContext),
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          trailing:
              selectedIndex == index
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
          onTap: () {
            setState(() => selectedIndex = index);
            widget._onLanguageSelected?.call(widget._languages[index]);
          },
        );
      },
    );
  }
}
