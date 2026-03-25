import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson_5_4/core/error/failure.dart';
import 'package:lesson_5_4/data/datasours/api_service.dart';
import 'package:lesson_5_4/data/weather_model.dart';
import 'package:lesson_5_4/domain/repository.dart';

@LazySingleton(as: WeatherRepository)
class RepositoryImpl implements WeatherRepository {
  RepositoryImpl({required this.apiService});

  final ApiService apiService;

  @override
  Future<Either<Failure, WeatherWrapper>> getWeather() async {
    try {
      final result = await apiService.getWeather();
      return Right(result);
    } on DioException catch (e) {
      return Left(
        ServerFailure(message: e.response?.data['error'] ?? "Not found"),
      );
    } catch (e) {
      return Left(UnImplementedFailure(message: e.toString()));
    }
  }
}
