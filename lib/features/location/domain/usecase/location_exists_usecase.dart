import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class LocationExistsUseCase {
  const LocationExistsUseCase(this._repository);

  final LocationRepository _repository;

  bool call(double lat, double lon, {String? excludeId}) =>
      _repository.locationExists(lat, lon, excludeId: excludeId);
}
