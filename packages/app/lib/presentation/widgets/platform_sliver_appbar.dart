import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class PlatformSliverAppbar extends StatelessWidget {
  const PlatformSliverAppbar({
    super.key,
    List<Widget>? actions,
    bool? centerTitle,
    Widget? title,
    Widget? leading,
    bool stretch = false,
    bool floating = false,
  }) : _actions = actions,
       _centerTitle = centerTitle,
       _title = title,
       _leading = leading,
       _stretch = stretch,
       _floating = floating;

  final List<Widget>? _actions;
  final Widget? _title;
  final bool? _centerTitle;
  final bool _stretch;
  final Widget? _leading;
  final bool _floating;

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      // An opaque colour here overrides the bar's own translucency, so with
      // Liquid Glass on it is left null and iOS renders its real material
      // rather than a blur this app painted to imitate one.
      final glass = GlassScope.isActiveIn(context);
      return CupertinoSliverNavigationBar(
        leading:
            _leading ?? BackButton(onPressed: () => Navigator.pop(context)),
        trailing: _actions != null ? Row(children: _actions) : null,
        alwaysShowMiddle: _centerTitle ?? true,
        stretch: _stretch,
        largeTitle: _title,
        backgroundColor: glass
            ? null
            : context.theme.appBarTheme.backgroundColor ??
                  context.theme.colorScheme.surfaceBright,
        brightness: context.brightness,
      );
    }
    return SliverAppBar(
      leading: _leading,
      actions: _actions,
      centerTitle: _centerTitle,
      title: _title,
      floating: _floating,
      backgroundColor:
          context.theme.appBarTheme.backgroundColor ??
          context.theme.colorScheme.surfaceBright,
      shape: context.theme.appBarTheme.shape,
      stretch: _stretch,
    );
  }
}
