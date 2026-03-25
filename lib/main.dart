import 'package:flutter/material.dart';
import 'package:lesson_5_4/app/di/inject_model.dart';
import 'package:lesson_5_4/presentation/screen/weather_page.dart';

void main() {
  configureDependencies();

  runApp(
    SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Weather App",
        home: WeatherPage(), 
      ),
    ),
  );
}
