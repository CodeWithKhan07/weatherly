import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherlyPalette extends ThemeExtension<WeatherlyPalette> {
  const WeatherlyPalette({
    required this.gradientTop,
    required this.gradientMiddle,
    required this.gradientBottom,
    required this.glass,
    required this.glassStrong,
    required this.glassBorder,
    required this.glassShadow,
    required this.mutedText,
    required this.warningBackground,
    required this.warningText,
    required this.orbOne,
    required this.orbTwo,
    required this.navInactive,
  });

  final Color gradientTop;
  final Color gradientMiddle;
  final Color gradientBottom;
  final Color glass;
  final Color glassStrong;
  final Color glassBorder;
  final Color glassShadow;
  final Color mutedText;
  final Color warningBackground;
  final Color warningText;
  final Color orbOne;
  final Color orbTwo;
  final Color navInactive;

  LinearGradient get backgroundGradient => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradientTop, gradientMiddle, gradientBottom],
  );

  @override
  WeatherlyPalette copyWith({
    Color? gradientTop,
    Color? gradientMiddle,
    Color? gradientBottom,
    Color? glass,
    Color? glassStrong,
    Color? glassBorder,
    Color? glassShadow,
    Color? mutedText,
    Color? warningBackground,
    Color? warningText,
    Color? orbOne,
    Color? orbTwo,
    Color? navInactive,
  }) {
    return WeatherlyPalette(
      gradientTop: gradientTop ?? this.gradientTop,
      gradientMiddle: gradientMiddle ?? this.gradientMiddle,
      gradientBottom: gradientBottom ?? this.gradientBottom,
      glass: glass ?? this.glass,
      glassStrong: glassStrong ?? this.glassStrong,
      glassBorder: glassBorder ?? this.glassBorder,
      glassShadow: glassShadow ?? this.glassShadow,
      mutedText: mutedText ?? this.mutedText,
      warningBackground: warningBackground ?? this.warningBackground,
      warningText: warningText ?? this.warningText,
      orbOne: orbOne ?? this.orbOne,
      orbTwo: orbTwo ?? this.orbTwo,
      navInactive: navInactive ?? this.navInactive,
    );
  }

  @override
  WeatherlyPalette lerp(ThemeExtension<WeatherlyPalette>? other, double t) {
    if (other is! WeatherlyPalette) {
      return this;
    }

    return WeatherlyPalette(
      gradientTop: Color.lerp(gradientTop, other.gradientTop, t)!,
      gradientMiddle: Color.lerp(gradientMiddle, other.gradientMiddle, t)!,
      gradientBottom: Color.lerp(gradientBottom, other.gradientBottom, t)!,
      glass: Color.lerp(glass, other.glass, t)!,
      glassStrong: Color.lerp(glassStrong, other.glassStrong, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      glassShadow: Color.lerp(glassShadow, other.glassShadow, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      warningBackground: Color.lerp(
        warningBackground,
        other.warningBackground,
        t,
      )!,
      warningText: Color.lerp(warningText, other.warningText, t)!,
      orbOne: Color.lerp(orbOne, other.orbOne, t)!,
      orbTwo: Color.lerp(orbTwo, other.orbTwo, t)!,
      navInactive: Color.lerp(navInactive, other.navInactive, t)!,
    );
  }
}

class AppTheme {
  AppTheme._();

  static const Color _lightPrimary = Color(0xFF005EB1);
  static const Color _lightPrimaryContainer = Color(0xFF66A6FF);
  static const Color _lightSecondary = Color(0xFF00696E);
  static const Color _lightSecondaryContainer = Color(0xFF82F1F8);
  static const Color _lightTertiary = Color(0xFF5C5D6E);
  static const Color _lightSurface = Color(0xFFF7F9FC);
  static const Color _lightOnSurface = Color(0xFF191C1E);
  static const Color _lightOnSurfaceVariant = Color(0xFF414752);
  static const Color _lightOutline = Color(0xFF727783);
  static const Color _lightOutlineVariant = Color(0xFFC1C6D4);
  static const Color _lightError = Color(0xFFBA1A1A);

  static const Color _darkPrimary = Color(0xFF8FC2FF);
  static const Color _darkPrimaryContainer = Color(0xFF174C80);
  static const Color _darkSecondary = Color(0xFF80E7ED);
  static const Color _darkSecondaryContainer = Color(0xFF114C53);
  static const Color _darkTertiary = Color(0xFFC4C6DD);
  static const Color _darkSurface = Color(0xFF09111C);
  static const Color _darkOnSurface = Color(0xFFEAF2FF);
  static const Color _darkOnSurfaceVariant = Color(0xFFAAB8CC);
  static const Color _darkOutline = Color(0xFF6A798B);
  static const Color _darkOutlineVariant = Color(0xFF2B3B4D);
  static const Color _darkError = Color(0xFFFFB4AB);

  static const WeatherlyPalette _lightPalette = WeatherlyPalette(
    gradientTop: Color(0xFF89C4E1),
    gradientMiddle: Color(0xFFB8D4F0),
    gradientBottom: Color(0xFFD6E8F7),
    glass: Color(0x55FFFFFF),
    glassStrong: Color(0x73FFFFFF),
    glassBorder: Color(0x80FFFFFF),
    glassShadow: Color(0x18000000),
    mutedText: Color(0x801C1C1E),
    warningBackground: Color(0x66FFF4E5),
    warningText: Color(0xFF5C4210),
    orbOne: Color(0x55FFFFFF),
    orbTwo: Color(0x3399C5FF),
    navInactive: Color(0x661C1C1E),
  );

  static const WeatherlyPalette _darkPalette = WeatherlyPalette(
    gradientTop: Color(0xFF0A1423),
    gradientMiddle: Color(0xFF10243A),
    gradientBottom: Color(0xFF16324C),
    glass: Color(0x5A13263B),
    glassStrong: Color(0x801B3550),
    glassBorder: Color(0x40E2EEFF),
    glassShadow: Color(0x16000000),
    mutedText: Color(0xB3D3DEEF),
    warningBackground: Color(0x33F59E0B),
    warningText: Color(0xFFFFD89A),
    orbOne: Color(0x226BA8FF),
    orbTwo: Color(0x2236E0C7),
    navInactive: Color(0xB8D7EBFF),
  );

  static TextTheme _buildTextTheme({
    required Color onSurface,
    required Color onSurfaceVariant,
  }) {
    final robotoFlex = GoogleFonts.robotoFlexTextTheme();
    final manrope = GoogleFonts.manropeTextTheme();

    return TextTheme(
      displayLarge: robotoFlex.displayLarge!.copyWith(
        fontSize: 80,
        fontWeight: FontWeight.w200,
        letterSpacing: -4,
        color: onSurface,
        height: 1,
      ),
      displayMedium: robotoFlex.displayMedium!.copyWith(
        fontSize: 48,
        fontWeight: FontWeight.w300,
        letterSpacing: -2,
        color: onSurface,
      ),
      displaySmall: robotoFlex.displaySmall!.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        color: onSurface,
      ),
      headlineLarge: robotoFlex.headlineLarge!.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: onSurface,
      ),
      headlineMedium: robotoFlex.headlineMedium!.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineSmall: robotoFlex.headlineSmall!.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      titleLarge: robotoFlex.titleLarge!.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      titleMedium: robotoFlex.titleMedium!.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleSmall: robotoFlex.titleSmall!.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      bodyLarge: manrope.bodyLarge!.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: onSurface,
      ),
      bodyMedium: manrope.bodyMedium!.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: onSurface,
      ),
      bodySmall: manrope.bodySmall!.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: onSurfaceVariant,
      ),
      labelLarge: manrope.labelLarge!.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: onSurface,
      ),
      labelMedium: manrope.labelMedium!.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: onSurfaceVariant,
      ),
      labelSmall: manrope.labelSmall!.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.2,
        color: onSurfaceVariant,
      ),
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required WeatherlyPalette palette,
  }) {
    final textTheme = _buildTextTheme(
      onSurface: colorScheme.onSurface,
      onSurfaceVariant: colorScheme.onSurfaceVariant,
    );

    final overlayStyle = brightness == Brightness.dark
        ? const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: _darkSurface,
            systemNavigationBarIconBrightness: Brightness.light,
            systemNavigationBarDividerColor: Colors.transparent,
            systemNavigationBarContrastEnforced: false,
          )
        : const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            systemNavigationBarColor: _lightSurface,
            systemNavigationBarIconBrightness: Brightness.dark,
            systemNavigationBarDividerColor: Colors.transparent,
            systemNavigationBarContrastEnforced: false,
          );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      extensions: [palette],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: overlayStyle,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
      cardTheme: CardThemeData(
        color: palette.glass,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
          side: BorderSide(color: palette.glassBorder, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.glass,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99),
          borderSide: BorderSide(color: palette.glassBorder, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99),
          borderSide: BorderSide(color: palette.glassBorder, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99),
          borderSide: BorderSide(color: palette.glassStrong, width: 1.5),
        ),
        hintStyle: textTheme.bodyMedium!.copyWith(color: palette.mutedText),
        prefixIconColor: colorScheme.onSurfaceVariant,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.glass,
        side: BorderSide(color: palette.glassBorder, width: 1),
        shape: const StadiumBorder(),
        labelStyle: textTheme.labelLarge,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      ),
      dividerTheme: DividerThemeData(
        color: palette.glassBorder,
        thickness: 0.5,
        space: 0,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Color.alphaBlend(palette.glassStrong, colorScheme.surface),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      splashColor: palette.glassStrong.withValues(alpha: 0.24),
      highlightColor: palette.glass.withValues(alpha: 0.16),
      splashFactory: InkRipple.splashFactory,
    );
  }

  static ThemeData get lightTheme => _buildTheme(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: _lightPrimary,
      primaryContainer: _lightPrimaryContainer,
      onPrimary: Colors.white,
      onPrimaryContainer: Color(0xFF003A72),
      secondary: _lightSecondary,
      secondaryContainer: _lightSecondaryContainer,
      onSecondary: Colors.white,
      onSecondaryContainer: Color(0xFF006E73),
      tertiary: _lightTertiary,
      surface: _lightSurface,
      onSurface: _lightOnSurface,
      onSurfaceVariant: _lightOnSurfaceVariant,
      outline: _lightOutline,
      outlineVariant: _lightOutlineVariant,
      error: _lightError,
      onError: Colors.white,
    ),
    palette: _lightPalette,
  );

  static ThemeData get darkTheme => _buildTheme(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: _darkPrimary,
      primaryContainer: _darkPrimaryContainer,
      onPrimary: Color(0xFF042A4E),
      onPrimaryContainer: Color(0xFFD5E7FF),
      secondary: _darkSecondary,
      secondaryContainer: _darkSecondaryContainer,
      onSecondary: Color(0xFF002F34),
      onSecondaryContainer: Color(0xFFB9F6FA),
      tertiary: _darkTertiary,
      surface: _darkSurface,
      onSurface: _darkOnSurface,
      onSurfaceVariant: _darkOnSurfaceVariant,
      outline: _darkOutline,
      outlineVariant: _darkOutlineVariant,
      error: _darkError,
      onError: Color(0xFF690005),
    ),
    palette: _darkPalette,
  );
}
