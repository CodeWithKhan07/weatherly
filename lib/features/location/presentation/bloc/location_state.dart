import 'package:weatherly/features/location/domain/entity/location_entity.dart';

sealed class LocationState {}

final class LocationInitial extends LocationState {}

// ── GPS ───────────────────────────────────────────────────────────────────────

final class LocationGpsLoading extends LocationState {}

final class LocationGpsResolved extends LocationState {
  LocationGpsResolved(this.location);
  final LocationEntity location;
}

final class LocationGpsFailure extends LocationState {
  LocationGpsFailure(this.message);
  final String message;
}

// ── All Locations ─────────────────────────────────────────────────────────────

final class LocationsLoaded extends LocationState {
  LocationsLoaded(this.locations);
  final List<LocationEntity> locations;
}

// ── Active Location ───────────────────────────────────────────────────────────

final class ActiveLocationChanged extends LocationState {
  ActiveLocationChanged(this.location);
  final LocationEntity location;
}

final class ActiveLocationLoaded extends LocationState {
  ActiveLocationLoaded(this.location);
  final LocationEntity? location;
}

// ── Search ────────────────────────────────────────────────────────────────────

final class LocationSearchLoading extends LocationState {}

final class LocationSearchSuccess extends LocationState {
  LocationSearchSuccess(this.results);
  final List<LocationEntity> results;
}

final class LocationSearchEmpty extends LocationState {}

final class LocationSearchFailure extends LocationState {
  LocationSearchFailure(this.message);
  final String message;
}

// ── Mutations ─────────────────────────────────────────────────────────────────

final class LocationSaving extends LocationState {}

final class LocationSaveSuccess extends LocationState {
  LocationSaveSuccess(this.location);
  final LocationEntity location;
}

final class LocationUpdateSuccess extends LocationState {
  LocationUpdateSuccess(this.location);
  final LocationEntity location;
}

final class LocationAlreadyExists extends LocationState {}

final class LocationFailure extends LocationState {
  LocationFailure(this.message);
  final String message;
}
