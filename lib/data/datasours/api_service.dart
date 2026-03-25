import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson_5_4/data/weather_model.dart';

@Injectable()
class ApiService {
  Future<WeatherWrapper> getWeather() async {
    final dio = Dio();

    final response = await dio.get(
      "https://api.openweathermap.org/data/2.5/weather?appid=23c17f48c020d4453ffaa1f51227a0e8&q=bishkek&units=metric&lang=ru",
    );

    final data = response.data;

    return WeatherWrapper.fromJson(data);
  }
}
