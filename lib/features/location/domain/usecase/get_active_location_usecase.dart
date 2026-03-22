import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';

class GetActiveLocationUseCase {
  const GetActiveLocationUseCase(this._repository);

  final LocationRepository _repository;

  LocationEntity? call() => _repository.getActiveLocation();
}
