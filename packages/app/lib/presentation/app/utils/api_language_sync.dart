import 'package:material_ui/material_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Keeps [ApiLanguage] pointed at the language the app is actually rendering
/// in, so the API answers in the same one.
///
/// ## Why `Localizations.localeOf` and not the cubit
///
/// The cubit holds what the user picked, which is not always what is on
/// screen: `ca-ES-valencia` renders through the Catalan delegate, and a device
/// locale the app does not ship falls back to Spanish. This reads the locale
/// the delegates actually resolved to, which is the one the labels, the terms
/// and the push copy all have to agree on.
///
/// ## Why in the tree at all
///
/// It has to sit under `Localizations`, which only exists inside MaterialApp —
/// hence the `builder`. `didChangeDependencies` rather than `build`, so the
/// write happens once per locale change instead of on every rebuild, and never
/// in the middle of one.
class ApiLanguageSync extends StatefulWidget {
  const ApiLanguageSync({required this.child, super.key});

  /// The app underneath.
  final Widget child;

  @override
  State<ApiLanguageSync> createState() => _ApiLanguageSyncState();
}

class _ApiLanguageSyncState extends State<ApiLanguageSync> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // toLanguageTag gives `ca-ES-valencia` and `en-GB`, both of which the
    // server falls back from on its own. Nothing to normalise here.
    ApiLanguage.tag = Localizations.localeOf(context).toLanguageTag();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
