import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class ClearAllLocationsUseCase {
  const ClearAllLocationsUseCase(this._repository);

  final LocationRepository _repository;

  Future<void> call() => _repository.clearAllLocations();
}
