import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class SearchLocationsUseCase {
  const SearchLocationsUseCase(this._repository);

  final LocationRepository _repository;

  Future<List<LocationEntity>> call(String query) =>
      _repository.searchLocations(query);
}
