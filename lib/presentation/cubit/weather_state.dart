part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class LoadingState extends WeatherState {}

final class LoadedState extends WeatherState {
  final WeatherWrapper weather;

  LoadedState(this.weather);
}

final class ErrorState extends WeatherState {
  final String error;

  ErrorState(this.error);
}
