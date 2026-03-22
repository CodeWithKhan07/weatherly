import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class GetAllLocationsUseCase {
  const GetAllLocationsUseCase(this._repository);

  final LocationRepository _repository;

  List<LocationEntity> call() => _repository.getAllLocations();
}
