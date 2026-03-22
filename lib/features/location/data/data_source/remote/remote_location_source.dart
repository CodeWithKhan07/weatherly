import 'package:dio/dio.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/exceptions/app_exceptions.dart';
import 'package:weatherly/core/network/dio_client.dart';
import 'package:weatherly/core/network/dio_exception_mapper.dart';
import 'package:weatherly/features/location/data/models/location_model.dart';

class RemoteLocationSource {
  Future<List<LocationModel>> searchLocations(String query) async {
    try {
      final response = await DioClient.geocoding.get(
        'search',
        queryParameters: {
          'name': query,
          'count': AppConstants.geocodingResultCount,
          'language': 'en',
          'format': 'json',
        },
      );

      final results = response.data['results'];

      if (results == null) throw const NoCitiesFoundException();

      return (results as List)
          .map((json) => LocationModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e, fallback: const GeocodingException());
    }
  }
}
