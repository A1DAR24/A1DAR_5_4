import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson_5_4/data/weather_model.dart';
import 'package:lesson_5_4/domain/get_weather_usecase.dart';
import 'package:meta/meta.dart';

part 'weather_state.dart';

@injectable 
class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this.getWeather) : super(WeatherInitial());
  final GetWeatherUsecase getWeather;


  Future<void> loadWeather() async {
    try {
      emit(LoadingState());

      final result = await getWeather(NoParam());

      result.fold(
        (failure) => emit(ErrorState(failure.message)),
        (data) => emit(LoadedState(data)),
      );
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}
