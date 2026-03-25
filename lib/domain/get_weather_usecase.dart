
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson_5_4/core/error/failure.dart';
import 'package:lesson_5_4/core/usecase/usecase.dart';
import 'package:lesson_5_4/data/weather_model.dart';
import 'package:lesson_5_4/domain/repository.dart';

@lazySingleton
class GetWeatherUsecase implements UseCase<WeatherWrapper, NoParam>{
  final WeatherRepository repository;

  GetWeatherUsecase({required this.repository});

  @override
  Future<Either<Failure, WeatherWrapper>> call(params) async {
    return repository.getWeather();
  }

  
}

class NoParam{}