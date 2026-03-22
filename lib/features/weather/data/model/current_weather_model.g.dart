// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_weather_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CurrentWeatherModelAdapter extends TypeAdapter<CurrentWeatherModel> {
  @override
  final int typeId = 2;

  @override
  CurrentWeatherModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CurrentWeatherModel(
      temperature: fields[0] as double,
      apparentTemperature: fields[1] as double,
      humidity: fields[2] as int,
      weatherCode: fields[3] as int,
      windSpeed: fields[4] as double,
      windDirection: fields[5] as int,
      cloudCover: fields[6] as int,
      visibility: fields[7] as double,
      pressure: fields[8] as double,
      precipitation: fields[9] as double,
      isDay: fields[10] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, CurrentWeatherModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.temperature)
      ..writeByte(1)
      ..write(obj.apparentTemperature)
      ..writeByte(2)
      ..write(obj.humidity)
      ..writeByte(3)
      ..write(obj.weatherCode)
      ..writeByte(4)
      ..write(obj.windSpeed)
      ..writeByte(5)
      ..write(obj.windDirection)
      ..writeByte(6)
      ..write(obj.cloudCover)
      ..writeByte(7)
      ..write(obj.visibility)
      ..writeByte(8)
      ..write(obj.pressure)
      ..writeByte(9)
      ..write(obj.precipitation)
      ..writeByte(10)
      ..write(obj.isDay);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CurrentWeatherModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
