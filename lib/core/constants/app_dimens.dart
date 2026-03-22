/// Design-system spacing, radius, and size tokens.
///
/// Every hardcoded padding, margin, border-radius, and icon-size across the UI
/// should reference this class so that changes propagate in a single place.
class AppDimens {
  AppDimens._();

  // ── Spacing scale ──────────────────────────────────────────────────────────

  static const double xs = 4;
  static const double s = 8;
  static const double sm = 10;
  static const double m = 12;
  static const double ml = 14;
  static const double l = 16;
  static const double xl = 18;
  static const double xxl = 20;
  static const double xxxl = 24;
  static const double huge = 28;
  static const double massive = 32;
  static const double jumbo = 48;

  // ── Border radius ──────────────────────────────────────────────────────────

  static const double radiusS = 12;
  static const double radiusM = 14;
  static const double radiusMl = 16;
  static const double radiusL = 18;
  static const double radiusXl = 20;
  static const double radiusXxl = 24;
  static const double radiusXxxl = 28;
  static const double radiusHuge = 32;
  static const double radiusJumbo = 36;
  static const double radiusPill = 999;

  // ── Icon sizes ─────────────────────────────────────────────────────────────

  static const double iconXs = 14;
  static const double iconS = 18;
  static const double iconM = 20;
  static const double iconMl = 22;
  static const double iconL = 28;
  static const double iconXl = 34;
  static const double iconXxl = 44;
  static const double iconHuge = 52;
  static const double iconJumbo = 64;

  // ── Component sizes ────────────────────────────────────────────────────────

  static const double navBarHeight = 76;
  static const double searchBarGpsButtonSize = 56;
  static const double searchBarGpsButtonRadius = 18;
  static const double splashIconSize = 120;
  static const double splashIconRadius = 32;
  static const double splashIconPadding = 24;
  static const double loaderSize = 72;
  static const double metricGridMainAxisExtent = 166;
  static const double settingsAppBarExpandedHeight = 120;
  static const double weatherAppBarExpandedHeight = 176;
  static const double hourlyTimeColumnWidth = 62;
  static const double weeklyDayColumnWidth = 90;
  static const double temperatureBandHeight = 8;
  static const double dividerWidth = 1;
  static const double dividerHeight = 76;
  static const double savedLocationButtonSize = 44;
  static const double locationTileIconSize = 28;
  static const double locationTileIconPadding = 8;
  static const double gpsSpinnerSize = 22;

  // ── Paddings (named patterns) ──────────────────────────────────────────────

  static const double pagePaddingH = 20;
  static const double headerPaddingH = 24;
  static const double headerPaddingTop = 18;
  static const double cardPadding = 14;
  static const double sectionPadding = 18;
  static const double bottomNavPaddingH = 20;
  static const double bottomNavPaddingBottom = 16;

  // ── Bottom sheet / safe area supplements ───────────────────────────────────

  static const double bottomSafeAreaExtra = 112;
}
