import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_models.dart';
// import 'package:weather_app/models/weather_models.dart';

class Weatherinfo extends StatelessWidget {
  const Weatherinfo({super.key, required this.weather});
  final WeatherModels weather;
  @override
  Widget build(BuildContext context) {
    WeatherModels weatherModels = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModels!;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getThemeColor(weatherModels.weatherCondition)[500]!,
            getThemeColor(weatherModels.weatherCondition)[300]!,
            getThemeColor(weatherModels.weatherCondition)[50]!,
          ],
          begin: Alignment.topCenter,
          end: AlignmentGeometry.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weatherModels.cityName,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          Text(
            'Last update at ${weatherModels.date.hour}:${weatherModels.date.minute}',
            style: TextStyle(fontSize: 20),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20, right: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.network(
                  'https:${weatherModels.image}',
                  width: 80,
                  height: 80,
                ),
                Text('17', style: TextStyle(fontSize: 30)),
                Column(
                  children: [
                    Text(
                      'MaxTempe :${weatherModels.maxtemp}',
                      style: TextStyle(fontSize: 15),
                    ),
                    Text('MaxTempe :${weatherModels.mintemp}'),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            weatherModels.weatherCondition,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
