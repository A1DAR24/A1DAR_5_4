
import 'package:json_annotation/json_annotation.dart';

part 'weather_model.g.dart';

@JsonSerializable()
class WeatherWrapper{
  WeatherWrapper(this.name, this.timeZone, this.weather, this.main, this.wind,this.sys);

  final String name;
  @JsonKey(name: 'timezone')
  final int timeZone;
  final List<WeatherModel> weather;
  final MainModel main;
  final WindModel wind;
  final SysModel sys;

  factory WeatherWrapper.fromJson(Map<String, dynamic> json) => _$WeatherWrapperFromJson(json);
}

@JsonSerializable()
class WeatherModel{
  WeatherModel(this.description);

  final String description;

  factory WeatherModel.fromJson(Map<String, dynamic> json) => _$WeatherModelFromJson(json);
}

@JsonSerializable()
class MainModel{
  MainModel(this.temp, this.feelsLike, this.seaLevel);

  final double temp;
  @JsonKey(name: 'feels_like')
  final double feelsLike;
  @JsonKey(name: 'sea_level')
  final double? seaLevel;

  factory MainModel.fromJson(Map<String, dynamic> json) => _$MainModelFromJson(json);
}

@JsonSerializable()
class WindModel{
  WindModel(this.speed);

  final double speed;

  factory WindModel.fromJson(Map<String, dynamic> json) => _$WindModelFromJson(json);
}

@JsonSerializable()
class SysModel{
  SysModel(this.sunrise, this.sunset );

  final int sunrise;
  final int sunset;

  factory SysModel.fromJson(Map<String, dynamic> json) => _$SysModelFromJson(json);
}
