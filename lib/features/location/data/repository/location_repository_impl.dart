import 'package:weatherly/features/location/data/data_source/local/local_location_source.dart';
import 'package:weatherly/features/location/data/data_source/remote/remote_location_source.dart';
import 'package:weatherly/features/location/data/models/location_model.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  const LocationRepositoryImpl({
    required this.remoteSource,
    required this.localSource,
  });

  final RemoteLocationSource remoteSource;
  final LocalLocationSource localSource;

  @override
  Future<List<LocationEntity>> searchLocations(String query) async {
    final models = await remoteSource.searchLocations(query);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<LocationEntity> getCurrentLocation() async {
    final model = await localSource.getCurrentLocation();
    return model.toEntity();
  }

  @override
  Future<void> saveLocation(LocationEntity location) async {
    await localSource.saveLocation(LocationModel.fromEntity(location));
  }

  @override
  Future<void> updateLocation(LocationEntity updated) async {
    await localSource.updateLocation(LocationModel.fromEntity(updated));
  }

  @override
  Future<void> setActiveLocation(LocationEntity location) async {
    await localSource.setActiveLocation(location.id);
  }

  @override
  List<LocationEntity> getAllLocations() {
    return localSource.getAllLocations().map((m) => m.toEntity()).toList();
  }

  @override
  LocationEntity? getActiveLocation() {
    return localSource.getActiveLocation()?.toEntity();
  }

  @override
  bool hasAnyLocation() => localSource.hasAnyLocation();

  @override
  bool locationExists(double lat, double lon, {String? excludeId}) {
    return localSource.locationExists(lat, lon, excludeId: excludeId);
  }

  @override
  Future<void> deleteLocation(LocationEntity location) async {
    await localSource.deleteLocation(location.id);
  }

  @override
  Future<void> clearAllLocations() => localSource.clearAllLocations();
}
