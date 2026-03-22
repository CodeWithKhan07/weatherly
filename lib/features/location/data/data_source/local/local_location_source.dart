import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart'
    hide LocationServiceDisabledException;
import 'package:uuid/uuid.dart';
import 'package:weatherly/core/exceptions/app_exceptions.dart';
import 'package:weatherly/core/storage/hive_service.dart';
import 'package:weatherly/features/location/data/models/location_model.dart';

class LocalLocationSource {
  const LocalLocationSource();
  // ── GPS ────────────────────────────────────────────────────────────────────

  Future<LocationModel> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw const LocationServiceDisabledException();
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw const LocationPermissionDeniedException();
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw const LocationPermissionPermanentlyDeniedException();
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );

      String cityName = 'Current Location';
      String? country;
      String? region;

      try {
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          cityName = place.locality?.isNotEmpty == true
              ? place.locality!
              : place.subAdministrativeArea?.isNotEmpty == true
              ? place.subAdministrativeArea!
              : place.administrativeArea ?? 'Current Location';
          region = place.administrativeArea;
          country = place.country;
        }
      } catch (e) {
        debugPrint('Reverse geocoding failed: $e');
      }

      return LocationModel(
        id: const Uuid().v4(),
        lat: position.latitude,
        lon: position.longitude,
        name: cityName,
        country: country,
        region: region,
        isActive: false,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw const LocationFetchException();
    }
  }

  // ── Hive Persistence ───────────────────────────────────────────────────────

  Future<void> saveLocation(LocationModel model) async {
    final box = HiveService.locationsBox;
    await _deactivateAll();
    model.isActive = true;
    await box.put(model.id, model);
  }

  Future<void> updateLocation(LocationModel updated) async {
    final box = HiveService.locationsBox;
    final existing = box.get(updated.id)!;
    existing.lat = updated.lat;
    existing.lon = updated.lon;
    existing.name = updated.name;
    existing.country = updated.country;
    existing.region = updated.region;
    await existing.save();
  }

  Future<void> setActiveLocation(String id) async {
    final box = HiveService.locationsBox;
    if (!box.containsKey(id)) return;
    await _deactivateAll();
    final model = box.get(id)!;
    model.isActive = true;
    await model.save();
  }

  List<LocationModel> getAllLocations() {
    return HiveService.locationsBox.values.toList();
  }

  LocationModel? getActiveLocation() {
    final box = HiveService.locationsBox;
    if (box.isEmpty) return null;
    try {
      return box.values.firstWhere((m) => m.isActive);
    } on StateError {
      debugPrint('No active location found, falling back to first entry');
      return box.values.first;
    }
  }

  bool hasAnyLocation() => HiveService.locationsBox.isNotEmpty;

  bool locationExists(double lat, double lon, {String? excludeId}) {
    return HiveService.locationsBox.values.any(
      (m) =>
          m.id != excludeId &&
          m.lat.toStringAsFixed(4) == lat.toStringAsFixed(4) &&
          m.lon.toStringAsFixed(4) == lon.toStringAsFixed(4),
    );
  }

  Future<void> deleteLocation(String id) async {
    final box = HiveService.locationsBox;
    final wasActive = box.get(id)?.isActive ?? false;
    await box.delete(id);
    if (wasActive && box.isNotEmpty) {
      final first = box.values.first;
      first.isActive = true;
      await first.save();
    }
  }

  Future<void> clearAllLocations() async {
    await HiveService.locationsBox.clear();
  }

  Future<void> _deactivateAll() async {
    for (final model in HiveService.locationsBox.values) {
      if (model.isActive) {
        model.isActive = false;
        await model.save();
      }
    }
  }
}
