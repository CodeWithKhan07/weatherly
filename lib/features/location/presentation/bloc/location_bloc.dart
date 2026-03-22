import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:weatherly/features/location/domain/usecase/clear_all_locations_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/delete_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_active_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_all_locations_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_current_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/location_exists_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/save_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/search_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/set_active_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/update_location_usecase.dart';

import 'location_event.dart';
import 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc({
    required GetCurrentLocationUseCase getCurrentLocation,
    required GetAllLocationsUseCase getAllLocations,
    required GetActiveLocationUseCase getActiveLocation,
    required SetActiveLocationUseCase setActiveLocation,
    required SearchLocationsUseCase searchLocations,
    required SaveLocationUseCase saveLocation,
    required UpdateLocationUseCase updateLocation,
    required LocationExistsUseCase locationExists,
    required DeleteLocationUseCase deleteLocation,
    required ClearAllLocationsUseCase clearAllLocations,
  }) : _getCurrentLocation = getCurrentLocation,
       _getAllLocations = getAllLocations,
       _getActiveLocation = getActiveLocation,
       _setActiveLocation = setActiveLocation,
       _searchLocations = searchLocations,
       _saveLocation = saveLocation,
       _updateLocation = updateLocation,
       _locationExists = locationExists,
       _deleteLocation = deleteLocation,
       _clearAllLocations = clearAllLocations,
       super(LocationInitial()) {
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<SearchLocationsEvent>(_onSearchLocations);
    on<SaveLocationEvent>(_onSaveLocation);
    on<UpdateLocationEvent>(_onUpdateLocation);
    on<SetActiveLocationEvent>(_onSetActiveLocation);
    on<GetAllLocationsEvent>(_onGetAllLocations);
    on<GetActiveLocationEvent>(_onGetActiveLocation);
    on<DeleteLocationEvent>(_onDeleteLocation);
    on<ClearAllLocationsEvent>(_onClearAllLocations);
    on<ClearSearchResultsEvent>(_onClearSearchResults);
  }

  final GetCurrentLocationUseCase _getCurrentLocation;
  final GetAllLocationsUseCase _getAllLocations;
  final GetActiveLocationUseCase _getActiveLocation;
  final SetActiveLocationUseCase _setActiveLocation;
  final SearchLocationsUseCase _searchLocations;
  final SaveLocationUseCase _saveLocation;
  final UpdateLocationUseCase _updateLocation;
  final LocationExistsUseCase _locationExists;
  final DeleteLocationUseCase _deleteLocation;
  final ClearAllLocationsUseCase _clearAllLocations;

  // ── GPS ─────────────────────────────────────────────────────────────────────

  Future<void> _onGetCurrentLocation(
    GetCurrentLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    emit(LocationGpsLoading());
    try {
      final location = await _getCurrentLocation();
      emit(LocationGpsResolved(location));
    } on Exception catch (e) {
      emit(LocationGpsFailure(e.toString()));
    }
  }

  // ── Search ───────────────────────────────────────────────────────────────────

  Future<void> _onSearchLocations(
    SearchLocationsEvent event,
    Emitter<LocationState> emit,
  ) async {
    if (event.query.trim().length < 2) {
      emit(LocationSearchEmpty());
      return;
    }
    emit(LocationSearchLoading());
    try {
      final results = await _searchLocations(event.query.trim());
      if (results.isEmpty) {
        emit(LocationSearchEmpty());
      } else {
        emit(LocationSearchSuccess(results));
      }
    } on Exception catch (e) {
      emit(LocationSearchFailure(e.toString()));
    }
  }

  // ── Save ─────────────────────────────────────────────────────────────────────

  Future<void> _onSaveLocation(
    SaveLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    if (_locationExists(event.location.lat, event.location.lon)) {
      emit(LocationAlreadyExists());
      return;
    }
    emit(LocationSaving());
    try {
      final isFirstLocation = _getAllLocations().isEmpty;
      final location = event.location.copyWith(
        id: event.location.id.isEmpty ? const Uuid().v4() : event.location.id,
        isActive: isFirstLocation,
      );
      await _saveLocation(location);
      emit(LocationSaveSuccess(location));
    } on Exception catch (e) {
      emit(LocationFailure(e.toString()));
    }
  }

  // ── Update ───────────────────────────────────────────────────────────────────

  Future<void> _onUpdateLocation(
    UpdateLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    if (_locationExists(
      event.location.lat,
      event.location.lon,
      excludeId: event.location.id,
    )) {
      emit(LocationAlreadyExists());
      return;
    }
    emit(LocationSaving());
    try {
      await _updateLocation(event.location);
      emit(LocationUpdateSuccess(event.location));
    } on Exception catch (e) {
      emit(LocationFailure(e.toString()));
    }
  }

  // ── Set Active ───────────────────────────────────────────────────────────────

  Future<void> _onSetActiveLocation(
    SetActiveLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    try {
      await _setActiveLocation(event.location);
      emit(ActiveLocationChanged(event.location));
      emit(LocationsLoaded(_getAllLocations()));
    } on Exception catch (e) {
      emit(LocationFailure(e.toString()));
    }
  }

  // ── All Locations ────────────────────────────────────────────────────────────

  void _onGetAllLocations(
    GetAllLocationsEvent event,
    Emitter<LocationState> emit,
  ) {
    emit(LocationsLoaded(_getAllLocations()));
  }

  // ── Active Location ──────────────────────────────────────────────────────────

  void _onGetActiveLocation(
    GetActiveLocationEvent event,
    Emitter<LocationState> emit,
  ) {
    emit(ActiveLocationLoaded(_getActiveLocation()));
  }

  // ── Delete ───────────────────────────────────────────────────────────────────

  Future<void> _onDeleteLocation(
    DeleteLocationEvent event,
    Emitter<LocationState> emit,
  ) async {
    try {
      await _deleteLocation(event.location);
      emit(LocationsLoaded(_getAllLocations()));
    } on Exception catch (e) {
      emit(LocationFailure(e.toString()));
    }
  }

  // ── Clear All ────────────────────────────────────────────────────────────────

  Future<void> _onClearAllLocations(
    ClearAllLocationsEvent event,
    Emitter<LocationState> emit,
  ) async {
    await _clearAllLocations();
    emit(LocationInitial());
  }

  // ── Clear Search ─────────────────────────────────────────────────────────────

  void _onClearSearchResults(
    ClearSearchResultsEvent event,
    Emitter<LocationState> emit,
  ) {
    emit(LocationSearchEmpty());
  }
}
