import 'package:weatherly/features/location/domain/entity/location_entity.dart';

sealed class LocationEvent {}

final class GetCurrentLocationEvent extends LocationEvent {}

final class SearchLocationsEvent extends LocationEvent {
  SearchLocationsEvent(this.query);
  final String query;
}

final class SaveLocationEvent extends LocationEvent {
  SaveLocationEvent(this.location);
  final LocationEntity location;
}

final class UpdateLocationEvent extends LocationEvent {
  UpdateLocationEvent(this.location);
  final LocationEntity location;
}

final class SetActiveLocationEvent extends LocationEvent {
  SetActiveLocationEvent(this.location);
  final LocationEntity location;
}

final class GetAllLocationsEvent extends LocationEvent {}

final class GetActiveLocationEvent extends LocationEvent {}

final class DeleteLocationEvent extends LocationEvent {
  DeleteLocationEvent(this.location);
  final LocationEntity location;
}

final class ClearAllLocationsEvent extends LocationEvent {}

final class ClearSearchResultsEvent extends LocationEvent {}
