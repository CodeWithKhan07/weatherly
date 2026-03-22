class AppConstants {
  AppConstants._();

  // --- Open-Meteo API ---
  static const String weatherBaseUrl = 'https://api.open-meteo.com/v1/forecast';
  static const String geocodingBaseUrl =
      'https://geocoding-api.open-meteo.com/v1/search';

  // --- Weather API parameters ---
  static const String currentParams =
      'temperature_2m,relative_humidity_2m,apparent_temperature,'
      'weather_code,wind_speed_10m,wind_direction_10m,'
      'cloud_cover,visibility,is_day,precipitation,surface_pressure';

  static const String hourlyParams =
      'temperature_2m,weather_code,precipitation_probability,'
      'wind_speed_10m,is_day';

  static const String dailyParams =
      'weather_code,temperature_2m_max,temperature_2m_min,'
      'sunrise,sunset,uv_index_max,precipitation_probability_max,'
      'precipitation_sum,wind_speed_10m_max';

  static const int forecastHours = 24;
  static const int forecastDays = 7;
  static const Duration weatherCacheDuration = Duration(minutes: 10);
  static const Duration weatherAutoRefreshInterval = Duration(minutes: 10);

  // --- SharedPreferences keys ---
  static const String prefCityName = 'saved_city_name';
  static const String prefCityLat = 'saved_city_lat';
  static const String prefCityLon = 'saved_city_lon';
  static const String prefTempUnit = 'pref_temp_unit';
  static const String prefWindUnit = 'pref_wind_unit';
  static const String prefThemeMode = 'pref_theme_mode';
  static const String prefPrecipitationUnit = 'pref_precipitation_unit';
  static const String prefPressureUnit = 'pref_pressure_unit';
  static const String prefDistanceUnit = 'pref_distance_unit';
  static const String prefNotificationsEnabled = 'pref_notifications_enabled';

  // --- Default location (Jhelum, Pakistan) ---
  static const String defaultCityName = 'Jhelum';
  static const double defaultLat = 32.9345;
  static const double defaultLon = 73.7310;

  // --- Geocoding ---
  static const int geocodingResultCount = 5;

  // --- Asset paths ---
  static const String iconsPath = 'assets/icons/';

  // --- Search debounce ---
  static const Duration searchDebounce = Duration(milliseconds: 350);

  // --- Weather alert thresholds ---
  static const double windAlertKmh = 60;
  static const double visibilityAlertMeters = 500;
  static const int thunderstormWmoCode = 95;
  static const Set<int> heavyRainWmoCodes = {65, 67, 82};
  static const Set<int> heavySnowWmoCodes = {75, 77, 86};

  // --- Meter normalization ---
  static const double precipitationMeterMax = 8;
  static const double windMeterMaxKmh = 60;
  static const double visibilityMeterMax = 10000;
  static const double pressureMeterBase = 960;
  static const double pressureMeterRange = 80;

  // --- Icon sizes ---
  static const double weatherIconSize = 72;

  // --- Animated background scene parameters ---
  static const double orbOneRadius = 220;
  static const double orbTwoRadius = 240;
  static const double orbOneOffsetX = 60;
  static const double orbOneAmplitudeX = 30;
  static const double orbOneOffsetY = -120;
  static const double orbOneAmplitudeY = 60;
  static const double orbTwoOffsetX = -70;
  static const double orbTwoAmplitudeX = 35;
  static const double orbTwoOffsetY = 100;
  static const double orbTwoAmplitudeY = 70;
  static const double clearOrbRadius = 150;
  static const double clearOrbX = 56;
  static const double clearOrbY = 92;
  static const double clearOrbSway = 10;
  static const double cloudBandOneTop = 92;
  static const double cloudBandOneWidthFactor = 0.5;
  static const double cloudBandOneHeight = 44;
  static const double cloudBandTwoTop = 164;
  static const double cloudBandTwoWidthFactor = 0.62;
  static const double cloudBandTwoHeight = 52;
  static const double cloudBandTwoPhaseOffset = 0.35;
  static const double fogBandOneTop = 108;
  static const double fogBandTwoTop = 188;
  static const double fogBandTwoPhaseOffset = 0.45;
  static const int drizzleDropCount = 7;
  static const double drizzleDropLength = 32;
  static const int rainDropCount = 10;
  static const double rainDropLength = 52;
  static const int stormDropCount = 12;
  static const double stormDropLength = 58;
  static const double stormCloudTop = 70;
  static const double stormCloudWidthFactor = 0.58;
  static const double stormCloudHeight = 48;
  static const double stormCloudPhaseOffset = 0.2;
  static const int snowflakeCount = 10;
  static const double orbAlpha = 0.82;
  static const double cloudSwayFactor = 0.06;
  static const double fogSwayFactor = 0.04;
  static const double fogBandHeight = 26;
  static const double fogBandOverflow = 20;
  static const double cloudGlassAlpha = 0.36;
  static const double cloudGlassEdgeAlpha = 0.08;
  static const double fogGlassAlpha = 0.18;
  static const double fogGlassEdgeAlpha = 0.03;
  static const double rainAlpha = 0.28;
  static const double rainStrokeWidth = 2;
  static const double rainSpanStart = 0.12;
  static const double rainSpanWidth = 0.76;
  static const double rainStartY = -90;
  static const double rainOverflow = 180;
  static const double rainAngleFactor = 0.03;
  static const double rainPhaseSeparation = 0.11;
  static const double snowAlpha = 0.65;
  static const double snowStartX = 0.08;
  static const double snowXSpacing = 0.075;
  static const double snowStartY = -40;
  static const double snowOverflow = 80;
  static const double snowBaseRadius = 4;
  static const double snowRadiusVariation = 3;
  static const double snowSwayAmplitude = 10;
  static const double snowPhaseSeparation = 0.09;
  static const double snowSwayFactor = 0.17;
  static const double stormFlashThreshold = 0.94;
  static const double stormFlashScale = 6;
  static const double stormMaxAlpha = 0.22;
  static const double stormPulseFrequency = 8;
  static const double orbGradientMidStop = 0.58;
  static const double orbGradientMidAlphaFactor = 0.22;
  static const double cloudBandLeftMarginFactor = 0.08;

  // --- Animated background durations (seconds) ---
  static const int bgDurationStorm = 6;
  static const int bgDurationRain = 8;
  static const int bgDurationSnow = 12;
  static const int bgDurationCloudy = 14;
  static const int bgDurationCalm = 16;

  // --- Page transition ---
  static const int pageTransitionMs = 320;
  static const int splashDelayMs = 2000;
  static const int animatedSwitcherMs = 240;
  static const int animatedSwitcherFastMs = 220;
}
