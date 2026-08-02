/// The loads the planner offers as one-tap presets.
///
/// Each preset is just a (duration, typical power) pair — the planner itself
/// knows nothing about appliances. Durations are the meaningful input: they
/// decide which window is cheapest. The wattages are **typical averages over a
/// full cycle**, used only for the cost estimate, which is why the UI labels
/// that figure as an estimate and prints the assumption alongside it.
enum AppliancePreset {
  /// A typical 40 degree cotton cycle.
  washingMachine(Duration(hours: 2), 800),

  /// A typical eco cycle, which is long and low-power.
  dishwasher(Duration(hours: 3), 700),

  /// Resistive drying — the heaviest common household load.
  tumbleDryer(Duration(hours: 2), 2000),

  /// An electric tank reheating.
  waterHeater(Duration(hours: 3), 1500),

  /// A single-phase home charger at 16 A.
  electricCar(Duration(hours: 6), 3400);

  const AppliancePreset(this.duration, this.watts);

  /// How long the load runs. This is what the window search is driven by.
  final Duration duration;

  /// Typical average draw in watts, for the cost estimate only.
  final int watts;

  /// The preset the screen opens on.
  static const AppliancePreset initial = AppliancePreset.washingMachine;
}
