import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class SetActiveLocationUseCase {
  const SetActiveLocationUseCase(this._repository);

  final LocationRepository _repository;

  Future<void> call(LocationEntity location) =>
      _repository.setActiveLocation(location);
}
