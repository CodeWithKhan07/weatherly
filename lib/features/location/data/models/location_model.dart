import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';

part 'location_model.g.dart';

@HiveType(typeId: 0)
class LocationModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  double lat;

  @HiveField(2)
  double lon;

  @HiveField(3)
  String name;

  @HiveField(4)
  String? country;

  @HiveField(5)
  String? region;

  @HiveField(6)
  bool isActive;

  LocationModel({
    required this.id,
    required this.lat,
    required this.lon,
    required this.name,
    this.country,
    this.region,
    this.isActive = false,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: const Uuid().v4(),
      lat: (json['latitude'] as num).toDouble(),
      lon: (json['longitude'] as num).toDouble(),
      name: json['name'] as String,
      country: json['country'] as String?,
      region: json['admin1'] as String?,
    );
  }

  factory LocationModel.fromEntity(LocationEntity entity) {
    return LocationModel(
      id: entity.id,
      lat: entity.lat,
      lon: entity.lon,
      name: entity.name,
      country: entity.country,
      region: entity.region,
      isActive: entity.isActive,
    );
  }

  LocationEntity toEntity() {
    return LocationEntity(
      id: id,
      lat: lat,
      lon: lon,
      name: name,
      country: country,
      region: region,
      isActive: isActive,
    );
  }
}
