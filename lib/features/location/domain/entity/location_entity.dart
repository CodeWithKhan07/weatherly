class LocationEntity {
  const LocationEntity({
    required this.id,
    required this.lat,
    required this.lon,
    required this.name,
    this.country,
    this.region,
    this.isActive = false,
  });

  final String id;
  final double lat;
  final double lon;
  final String name;
  final String? country;
  final String? region;
  final bool isActive;

  String get displayName {
    if (region != null && country != null) return '$name, $region, $country';
    if (country != null) return '$name, $country';
    return name;
  }

  LocationEntity copyWith({
    String? id,
    double? lat,
    double? lon,
    String? name,
    String? country,
    String? region,
    bool? isActive,
  }) {
    return LocationEntity(
      id: id ?? this.id,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      name: name ?? this.name,
      country: country ?? this.country,
      region: region ?? this.region,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
