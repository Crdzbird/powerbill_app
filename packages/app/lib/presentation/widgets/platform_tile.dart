import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';

class PlatformTile extends StatelessWidget {
  const PlatformTile({
    super.key,
    Widget? leading,
    Widget? title,
    Widget? subtitle,
    Widget? trailing,
    Widget? additionalInfo,
    FutureOr<void> Function()? onTap,
    bool isEnabled = true,
    bool isLoading = false,
  }) : _leading = leading,
       _title = title,
       _subtitle = subtitle,
       _trailing = trailing,
       _additionalInfo = additionalInfo,
       _onTap = onTap,
       _isEnabled = isEnabled,
       _isLoading = isLoading;

  factory PlatformTile.ios({
    required Widget title,
    Widget? subtitle,
    Widget? leading,
    Widget? trailing,
    Widget? additionalInfo,
    bool isEnabled = true,
    FutureOr<void> Function()? onTap,
  }) => PlatformTile(
    title: title,
    subtitle: subtitle,
    leading: leading,
    trailing: trailing,
    isEnabled: isEnabled,
    additionalInfo: additionalInfo,
    onTap: onTap,
  );

  factory PlatformTile.android({
    required Widget title,
    Widget? subtitle,
    Widget? leading,
    Widget? trailing,
    Widget? additionalInfo,
    bool isEnabled = true,
    FutureOr<void> Function()? onTap,
  }) => PlatformTile(
    title: title,
    subtitle: subtitle,
    leading: leading,
    trailing: trailing,
    isEnabled: isEnabled,
    additionalInfo: additionalInfo,
    onTap: onTap,
  );

  final Widget? _leading;
  final Widget? _title;
  final Widget? _subtitle;
  final Widget? _trailing;
  final Widget? _additionalInfo;
  final FutureOr<void> Function()? _onTap;
  final bool _isEnabled;
  final bool _isLoading;

  @override
  Widget build(BuildContext context) {
    if (context.isApple) {
      if (_isLoading) {
        return CupertinoListTile(
          title: _title ?? const SizedBox.shrink(),
          subtitle: _subtitle,
          additionalInfo: _additionalInfo,
          leading: _leading,
          trailing: _trailing,
        );
      }
      return CupertinoListTile(
        title: _title ?? const SizedBox.shrink(),
        subtitle: _subtitle,
        additionalInfo: _additionalInfo,
        leading: _leading,
        onTap: _isEnabled ? _onTap : null,
        trailing: _trailing,
      );
    }
    if (_isLoading) {
      return ListTile(
        leading: _leading,
        title: _title,
        subtitle: _subtitle,
        trailing: _trailing,
        isThreeLine: _subtitle != null,
        enabled: false,
      );
    }
    return ListTile(
      leading: _leading,
      title: _title,
      subtitle: _subtitle,
      trailing: _trailing,
      onTap: _isEnabled ? _onTap : null,
      isThreeLine: _subtitle != null,
      enabled: _isEnabled,
    );
  }
}
