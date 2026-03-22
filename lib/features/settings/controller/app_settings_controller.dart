import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/constants/unit_conversions.dart';
import 'package:weatherly/core/storage/storage_service.dart';

enum ThemePreference {
  system('System'),
  light('Light'),
  dark('Dark');

  const ThemePreference(this.label);

  final String label;
}

enum TemperatureUnit {
  celsius('Celsius', '°C'),
  fahrenheit('Fahrenheit', '°F');

  const TemperatureUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

enum WindSpeedUnit {
  kilometersPerHour('km/h', 'km/h'),
  milesPerHour('mph', 'mph'),
  metersPerSecond('m/s', 'm/s');

  const WindSpeedUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

enum PrecipitationUnit {
  millimeters('Millimeters', 'mm'),
  inches('Inches', 'in');

  const PrecipitationUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

enum PressureUnit {
  hectopascal('hPa', 'hPa'),
  inchesOfMercury('inHg', 'inHg');

  const PressureUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

enum DistanceUnit {
  metric('Metric', 'km'),
  imperial('Imperial', 'mi');

  const DistanceUnit(this.label, this.symbol);

  final String label;
  final String symbol;
}

class AppSettingsController extends ChangeNotifier {
  AppSettingsController._({required StorageService storage})
    : _storage = storage;

  final StorageService _storage;

  late ThemePreference _themePreference;
  late TemperatureUnit _temperatureUnit;
  late WindSpeedUnit _windSpeedUnit;
  late PrecipitationUnit _precipitationUnit;
  late PressureUnit _pressureUnit;
  late DistanceUnit _distanceUnit;
  late bool _notificationsEnabled;

  static Future<AppSettingsController> init(StorageService storage) async {
    final controller = AppSettingsController._(storage: storage);
    controller._themePreference = ThemePreference.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefThemeMode,
        ThemePreference.system.name,
      ),
    );
    controller._temperatureUnit = TemperatureUnit.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefTempUnit,
        TemperatureUnit.celsius.name,
      ),
    );
    controller._windSpeedUnit = WindSpeedUnit.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefWindUnit,
        WindSpeedUnit.kilometersPerHour.name,
      ),
    );
    controller._precipitationUnit = PrecipitationUnit.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefPrecipitationUnit,
        PrecipitationUnit.millimeters.name,
      ),
    );
    controller._pressureUnit = PressureUnit.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefPressureUnit,
        PressureUnit.hectopascal.name,
      ),
    );
    controller._distanceUnit = DistanceUnit.values.byName(
      storage.getStringOrDefault(
        AppConstants.prefDistanceUnit,
        DistanceUnit.metric.name,
      ),
    );
    controller._notificationsEnabled = storage.getBoolOrDefault(
      AppConstants.prefNotificationsEnabled,
      true,
    );
    return controller;
  }

  ThemePreference get themePreference => _themePreference;
  TemperatureUnit get temperatureUnit => _temperatureUnit;
  WindSpeedUnit get windSpeedUnit => _windSpeedUnit;
  PrecipitationUnit get precipitationUnit => _precipitationUnit;
  PressureUnit get pressureUnit => _pressureUnit;
  DistanceUnit get distanceUnit => _distanceUnit;
  bool get notificationsEnabled => _notificationsEnabled;

  ThemeMode get themeMode {
    switch (_themePreference) {
      case ThemePreference.system:
        return ThemeMode.system;
      case ThemePreference.light:
        return ThemeMode.light;
      case ThemePreference.dark:
        return ThemeMode.dark;
    }
  }

  Future<void> setThemePreference(ThemePreference value) async {
    if (_themePreference == value) {
      return;
    }
    _themePreference = value;
    await _storage.setString(AppConstants.prefThemeMode, value.name);
    notifyListeners();
  }

  Future<void> setTemperatureUnit(TemperatureUnit value) async {
    if (_temperatureUnit == value) {
      return;
    }
    _temperatureUnit = value;
    await _storage.setString(AppConstants.prefTempUnit, value.name);
    notifyListeners();
  }

  Future<void> setWindSpeedUnit(WindSpeedUnit value) async {
    if (_windSpeedUnit == value) {
      return;
    }
    _windSpeedUnit = value;
    await _storage.setString(AppConstants.prefWindUnit, value.name);
    notifyListeners();
  }

  Future<void> setPrecipitationUnit(PrecipitationUnit value) async {
    if (_precipitationUnit == value) {
      return;
    }
    _precipitationUnit = value;
    await _storage.setString(AppConstants.prefPrecipitationUnit, value.name);
    notifyListeners();
  }

  Future<void> setPressureUnit(PressureUnit value) async {
    if (_pressureUnit == value) {
      return;
    }
    _pressureUnit = value;
    await _storage.setString(AppConstants.prefPressureUnit, value.name);
    notifyListeners();
  }

  Future<void> setDistanceUnit(DistanceUnit value) async {
    if (_distanceUnit == value) {
      return;
    }
    _distanceUnit = value;
    await _storage.setString(AppConstants.prefDistanceUnit, value.name);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool value) async {
    if (_notificationsEnabled == value) {
      return;
    }
    _notificationsEnabled = value;
    await _storage.setBool(AppConstants.prefNotificationsEnabled, value);
    notifyListeners();
  }

  String formatTemperature(num celsius) {
    switch (_temperatureUnit) {
      case TemperatureUnit.celsius:
        return '${celsius.round()}${_temperatureUnit.symbol}';
      case TemperatureUnit.fahrenheit:
        final fahrenheit =
            celsius * UnitConversions.celsiusToFahrenheitFactor +
            UnitConversions.celsiusToFahrenheitOffset;
        return '${fahrenheit.round()}${_temperatureUnit.symbol}';
    }
  }

  String formatWind(num kilometersPerHour) {
    switch (_windSpeedUnit) {
      case WindSpeedUnit.kilometersPerHour:
        return '${kilometersPerHour.round()} ${_windSpeedUnit.symbol}';
      case WindSpeedUnit.milesPerHour:
        final milesPerHour =
            kilometersPerHour / UnitConversions.kmhToMphDivisor;
        return '${milesPerHour.toStringAsFixed(1)} ${_windSpeedUnit.symbol}';
      case WindSpeedUnit.metersPerSecond:
        final metersPerSecond =
            kilometersPerHour / UnitConversions.kmhToMsDivisor;
        return '${metersPerSecond.toStringAsFixed(1)} ${_windSpeedUnit.symbol}';
    }
  }

  String formatPrecipitation(num millimeters) {
    switch (_precipitationUnit) {
      case PrecipitationUnit.millimeters:
        return '${millimeters.toStringAsFixed(1)} ${_precipitationUnit.symbol}';
      case PrecipitationUnit.inches:
        final inches = millimeters / UnitConversions.mmToInchesDivisor;
        return '${inches.toStringAsFixed(2)} ${_precipitationUnit.symbol}';
    }
  }

  String formatPressure(num hectopascal) {
    switch (_pressureUnit) {
      case PressureUnit.hectopascal:
        return '${hectopascal.round()} ${_pressureUnit.symbol}';
      case PressureUnit.inchesOfMercury:
        final inchesOfMercury = hectopascal * UnitConversions.hpaToInHgFactor;
        return '${inchesOfMercury.toStringAsFixed(2)} ${_pressureUnit.symbol}';
    }
  }

  String formatVisibility(num meters) {
    switch (_distanceUnit) {
      case DistanceUnit.metric:
        if (meters >= UnitConversions.metersPerKilometer) {
          return '${(meters / UnitConversions.metersPerKilometer).toStringAsFixed(1)} km';
        }
        return '${meters.round()} m';
      case DistanceUnit.imperial:
        final miles = meters / UnitConversions.metersPerMile;
        if (miles >= UnitConversions.mileDisplayThreshold) {
          return '${miles.toStringAsFixed(1)} mi';
        }
        final feet = meters * UnitConversions.metersToFeetFactor;
        return '${feet.round()} ft';
    }
  }
}
