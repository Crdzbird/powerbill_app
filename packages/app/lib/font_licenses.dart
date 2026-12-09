import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Where the Selawik licence is bundled.
const String selawikLicenseAsset = 'assets/fonts/selawik/OFL.txt';

/// Lists the Selawik font's licence on the app's licences page.
///
/// The SIL Open Font License asks for its text to travel with the font. Only
/// a callback is registered here; the file is read when the page is opened.
void registerFontLicenses() => LicenseRegistry.addLicense(
  () async* {
    yield LicenseEntryWithLineBreaks(
      const ['Selawik'],
      await rootBundle.loadString(selawikLicenseAsset),
    );
  },
);
