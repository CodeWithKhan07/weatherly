/// Pure numeric conversion factors.
///
/// Centralises every "magic number" used in unit-conversion arithmetic so that
/// [AppSettingsController] (and any future converters) share the same source of
/// truth.
class UnitConversions {
  UnitConversions._();

  // ── Temperature ────────────────────────────────────────────────────────────

  static const double celsiusToFahrenheitFactor = 9 / 5;
  static const double celsiusToFahrenheitOffset = 32;

  // ── Wind speed ─────────────────────────────────────────────────────────────

  static const double kmhToMphDivisor = 1.609344;
  static const double kmhToMsDivisor = 3.6;

  // ── Precipitation ──────────────────────────────────────────────────────────

  static const double mmToInchesDivisor = 25.4;

  // ── Pressure ───────────────────────────────────────────────────────────────

  static const double hpaToInHgFactor = 0.0295299830714;

  // ── Distance ───────────────────────────────────────────────────────────────

  static const double metersPerKilometer = 1000;
  static const double metersPerMile = 1609.344;
  static const double metersToFeetFactor = 3.28084;
  static const double mileDisplayThreshold = 0.1;
}
