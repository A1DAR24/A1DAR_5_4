// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasours/api_service.dart' as _i641;
import '../../data/repository_impl.dart' as _i264;
import '../../domain/get_weather_usecase.dart' as _i205;
import '../../domain/repository.dart' as _i757;
import '../../presentation/cubit/weather_cubit.dart' as _i356;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i641.ApiService>(() => _i641.ApiService());
    gh.lazySingleton<_i757.WeatherRepository>(
      () => _i264.RepositoryImpl(apiService: gh<_i641.ApiService>()),
    );
    gh.lazySingleton<_i205.GetWeatherUsecase>(
      () => _i205.GetWeatherUsecase(repository: gh<_i757.WeatherRepository>()),
    );
    gh.factory<_i356.WeatherCubit>(
      () => _i356.WeatherCubit(gh<_i205.GetWeatherUsecase>()),
    );
    return this;
  }
}
