import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:local_preferences/local_preferences.dart';

/// Where the appliances somebody added are kept.
extension ApplianceStore on PreferencesDataSource {
  /// How many can be added.
  ///
  /// A limit rather than none, because the selector is a single scrolling row
  /// and a hundred chips in it is not a feature. High enough that no household
  /// reaches it by adding the things it actually owns.
  static const int maximum = 12;

  /// The shortest run worth planning. Under this the search would return the
  /// next interval whatever the prices did.
  static const Duration minimumRun = Duration(minutes: 15);

  /// The longest. Past a day the window search has nothing left to choose
  /// between, since it is planning over today and tomorrow at most.
  static const Duration maximumRun = Duration(hours: 12);

  /// The range of draws offered, in watts. A 1 W appliance is a typo and a
  /// 20 kW one is not on a domestic single-phase supply.
  static const int minimumWatts = 10;
  static const int maximumWatts = 11000;

  /// What has been added, oldest first. Unreadable entries are skipped.
  List<Appliance> get customAppliances => [
    for (final stored in read<List<String>>(_key) ?? const <String>[])
      ?Appliance.parse(stored),
  ];

  /// Adds [appliance], unless the list is full or already holds its name.
  ///
  /// Returns what is stored afterwards either way, so a caller does not have
  /// to ask again to find out whether anything changed.
  Future<List<Appliance>> addAppliance(Appliance appliance) async {
    final current = customAppliances;
    final taken = current.any((it) => _sameName(it, appliance));
    if (taken || current.length >= maximum) return current;
    return await _save([...current, appliance]);
  }

  /// Removes the appliance named like [appliance], if it is there.
  Future<List<Appliance>> removeAppliance(Appliance appliance) =>
      _save(customAppliances.where((it) => !_sameName(it, appliance)).toList());

  Future<List<Appliance>> _save(List<Appliance> appliances) async {
    await write<List<String>>(
      _key,
      value: [for (final it in appliances) it.toJson()],
    );
    return appliances;
  }

  /// Names are compared case-insensitively and trimmed, because "Dryer" and
  /// "dryer " are the same appliance to the person who typed both.
  static bool _sameName(Appliance a, Appliance b) =>
      a.name.trim().toLowerCase() == b.name.trim().toLowerCase();

  static String get _key => PreferencesEnum.customAppliances.cachedName;
}
