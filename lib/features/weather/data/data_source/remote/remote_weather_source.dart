import 'package:dio/dio.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/exceptions/app_exceptions.dart';
import 'package:weatherly/core/network/dio_client.dart';
import 'package:weatherly/core/network/dio_exception_mapper.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/data/model/weather_model.dart';

class RemoteWeatherSource {
  Future<WeatherModel> getWeather(LocationEntity location) async {
    try {
      final response = await DioClient.weather.get(
        'forecast',
        queryParameters: {
          'latitude': location.lat,
          'longitude': location.lon,
          'current': AppConstants.currentParams,
          'hourly': AppConstants.hourlyParams,
          'daily': AppConstants.dailyParams,
          'forecast_hours': AppConstants.forecastHours,
          'forecast_days': AppConstants.forecastDays,
          'timezone': 'auto',
        },
      );

      final data = response.data;
      if (data is! Map<String, dynamic> ||
          data['current'] == null ||
          data['hourly'] == null ||
          data['daily'] == null) {
        throw const WeatherNotFoundException();
      }

      return WeatherModel.fromJson(data, cityName: location.name);
    } on DioException catch (e) {
      throw mapDioException(
        e,
        badResponseMessage:
            'Weather service is unavailable right now. Try again later.',
      );
    } on FormatException {
      throw const WeatherParseException();
    }
  }
}
