// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherWrapper _$WeatherWrapperFromJson(Map<String, dynamic> json) =>
    WeatherWrapper(
      json['name'] as String,
      (json['timezone'] as num).toInt(),
      (json['weather'] as List<dynamic>)
          .map((e) => WeatherModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      MainModel.fromJson(json['main'] as Map<String, dynamic>),
      WindModel.fromJson(json['wind'] as Map<String, dynamic>),
      SysModel.fromJson(json['sys'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WeatherWrapperToJson(WeatherWrapper instance) =>
    <String, dynamic>{
      'name': instance.name,
      'timezone': instance.timeZone,
      'weather': instance.weather,
      'main': instance.main,
      'wind': instance.wind,
      'sys': instance.sys,
    };

WeatherModel _$WeatherModelFromJson(Map<String, dynamic> json) =>
    WeatherModel(json['description'] as String);

Map<String, dynamic> _$WeatherModelToJson(WeatherModel instance) =>
    <String, dynamic>{'description': instance.description};

MainModel _$MainModelFromJson(Map<String, dynamic> json) => MainModel(
  (json['temp'] as num).toDouble(),
  (json['feels_like'] as num).toDouble(),
  (json['sea_level'] as num?)?.toDouble(),
);

Map<String, dynamic> _$MainModelToJson(MainModel instance) => <String, dynamic>{
  'temp': instance.temp,
  'feels_like': instance.feelsLike,
  'sea_level': instance.seaLevel,
};

WindModel _$WindModelFromJson(Map<String, dynamic> json) =>
    WindModel((json['speed'] as num).toDouble());

Map<String, dynamic> _$WindModelToJson(WindModel instance) => <String, dynamic>{
  'speed': instance.speed,
};

SysModel _$SysModelFromJson(Map<String, dynamic> json) =>
    SysModel((json['sunrise'] as num).toInt(), (json['sunset'] as num).toInt());

Map<String, dynamic> _$SysModelToJson(SysModel instance) => <String, dynamic>{
  'sunrise': instance.sunrise,
  'sunset': instance.sunset,
};
