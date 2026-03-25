import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_5_4/app/di/inject_model.dart';
import 'package:lesson_5_4/presentation/cubit/weather_cubit.dart';
import 'dart:ui'; // Нужно для BackdropFilter

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final cubit = getIt<WeatherCubit>();

  @override
  void initState() {
    super.initState();
    cubit.loadWeather();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. Красивый градиентный фон в стиле Behance
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE0C3FC), // Нежно-фиолетовый
                  Color(0xFF8EC5FC), // Нежно-голубой
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: BlocBuilder<WeatherCubit, WeatherState>(
              bloc: cubit,
              builder: (context, state) {
                if (state is LoadingState) {
                  return const Center(child: CircularProgressIndicator(color: Colors.white));
                }

                if (state is LoadedState) {
                  final w = state.weather;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        // 🌆 Город
                        Text(
                          w.name.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 16,
                            letterSpacing: 4,
                            fontWeight: FontWeight.w300,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // 🌡 Главная температура
                        Text(
                          "${w.main.temp.toStringAsFixed(0)}°",
                          style: const TextStyle(
                            fontSize: 100,
                            fontWeight: FontWeight.w200,
                            color: Colors.black,
                          ),
                        ),
                        // ☁️ Описание
                        Text(
                          w.weather.first.description.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 40),
                        
                        // 📊 Сетка с данными (Glassmorphism)
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            children: [
                              _glassCard("FEELS LIKE", "${w.main.feelsLike}°", Icons.thermostat),
                              _glassCard("WIND", "${w.wind.speed} m/s", Icons.air),
                              _glassCard("SEA LEVEL", "${w.main.seaLevel}m", Icons.water_drop),
                              _glassCard("TIMEZONE", _formatTimezone(w.timeZone), Icons.public),
                              _glassCard("SUNRISE", _formatTime(w.sys.sunrise), Icons.wb_sunny_outlined),
                              _glassCard("SUNSET", _formatTime(w.sys.sunset), Icons.wb_twilight),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is ErrorState) {
                  return Center(
                    child: Text(
                      state.error,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  // Виджет стеклянной карточки
  Widget _glassCard(String title, String value, IconData icon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.black45, size: 24),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.black38,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimezone(int seconds) {
    final hours = seconds ~/ 3600;
    return "UTC ${hours >= 0 ? '+' : ''}$hours";
  }

  String _formatTime(int unix) {
    final dt = DateTime.fromMillisecondsSinceEpoch(unix * 1000);
    return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
  }
}