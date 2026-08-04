import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_models.dart';

class WeatherSevices {
  final Dio dio;
  final String basUrl = 'https://api.weatherapi.com/v1';
  final String ApiKey = '25e61c00f342432c85d222839260807';
  WeatherSevices(this.dio);
  Future<WeatherModels> getCurerentWeather({required String cityname}) async {
    //this is methode that is do the request

    try {
      Response response = await dio.get(
        '$basUrl/forecast.json?key=$ApiKey&q=$cityname&days=1',
      );

      WeatherModels weatherModels = WeatherModels.fromJson(response.data);
      return weatherModels;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ??
          ' oops there is an error , try later ,Dev hichem ';
      throw Exception(errorMessage);
    } catch (e) {
      log(e.toString());
      throw Exception(' oops there is an error , try later ,Dev hichem ');
    }
  }
}
