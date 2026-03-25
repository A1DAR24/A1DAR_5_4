import 'package:dartz/dartz.dart';
import 'package:lesson_5_4/core/error/failure.dart';
import 'package:lesson_5_4/data/weather_model.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherWrapper>> getWeather();
}