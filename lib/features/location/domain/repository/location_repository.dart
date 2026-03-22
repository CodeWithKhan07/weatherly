import 'package:weatherly/features/location/domain/entity/location_entity.dart';

abstract class LocationRepository {
  Future<List<LocationEntity>> searchLocations(String query);
  Future<LocationEntity> getCurrentLocation();
  Future<void> saveLocation(LocationEntity location);
  Future<void> updateLocation(LocationEntity updated);
  Future<void> setActiveLocation(LocationEntity location);
  List<LocationEntity> getAllLocations();
  LocationEntity? getActiveLocation();
  bool hasAnyLocation();
  bool locationExists(double lat, double lon, {String? excludeId});
  Future<void> deleteLocation(LocationEntity location);
  Future<void> clearAllLocations();
}
