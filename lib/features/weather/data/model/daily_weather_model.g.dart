// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyForecastModelAdapter extends TypeAdapter<DailyForecastModel> {
  @override
  final int typeId = 4;

  @override
  DailyForecastModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyForecastModel(
      date: fields[0] as DateTime,
      weatherCode: fields[1] as int,
      maxTemperature: fields[2] as double,
      minTemperature: fields[3] as double,
      sunrise: fields[4] as DateTime,
      sunset: fields[5] as DateTime,
      uvIndexMax: fields[6] as double,
      precipitationProbabilityMax: fields[7] as int,
      precipitationSum: fields[8] as double,
      maxWindSpeed: fields[9] as double,
    );
  }

  @override
  void write(BinaryWriter writer, DailyForecastModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.weatherCode)
      ..writeByte(2)
      ..write(obj.maxTemperature)
      ..writeByte(3)
      ..write(obj.minTemperature)
      ..writeByte(4)
      ..write(obj.sunrise)
      ..writeByte(5)
      ..write(obj.sunset)
      ..writeByte(6)
      ..write(obj.uvIndexMax)
      ..writeByte(7)
      ..write(obj.precipitationProbabilityMax)
      ..writeByte(8)
      ..write(obj.precipitationSum)
      ..writeByte(9)
      ..write(obj.maxWindSpeed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyForecastModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
