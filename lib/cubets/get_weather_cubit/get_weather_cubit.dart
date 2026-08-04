import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/weather_models.dart';
import 'package:weather_app/services/weather_sevices.dart';

class GetWeatherCubit extends Cubit<WeatherStatesGeneral> {
  GetWeatherCubit() : super(WeatherInitialState());
  WeatherModels? weatherModels;
  getweather({required String cityname}) async {
    try {
      weatherModels = await WeatherSevices(
        Dio(),
      ).getCurerentWeather(cityname: cityname);
      emit(WeatherLoadingStates(weatherModels: weatherModels!));
    } catch (e) {
      emit(WeatherFailurStates(errorMessage: e.toString()));
    }
  }
}
