// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_weather_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HourlyForecastModelAdapter extends TypeAdapter<HourlyForecastModel> {
  @override
  final int typeId = 3;

  @override
  HourlyForecastModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HourlyForecastModel(
      time: fields[0] as DateTime,
      temperature: fields[1] as double,
      weatherCode: fields[2] as int,
      precipitationProbability: fields[3] as int,
      windSpeed: fields[4] as double,
      isDay: fields[5] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, HourlyForecastModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.temperature)
      ..writeByte(2)
      ..write(obj.weatherCode)
      ..writeByte(3)
      ..write(obj.precipitationProbability)
      ..writeByte(4)
      ..write(obj.windSpeed)
      ..writeByte(5)
      ..write(obj.isDay);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HourlyForecastModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
