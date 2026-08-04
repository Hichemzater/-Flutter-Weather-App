import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_views.dart';

void main() {
  runApp(const WeatherMaindart());
}

class WeatherMaindart extends StatelessWidget {
  const WeatherMaindart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: CustomMatherialApp(),
    );
  }
}

class CustomMatherialApp extends StatelessWidget {
  const CustomMatherialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: false,
            primarySwatch: getThemeColor(
              BlocProvider.of<GetWeatherCubit>(
                context,
              ).weatherModels?.weatherCondition,
            ),
          ),
          home: BlocBuilder<GetWeatherCubit, WeatherStatesGeneral>(
            builder: (context, state) {
              return HomeView();
            },
          ),
        );
      },
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == 'Sunny' || condition == 'Clear') {
    return Colors.orange;
  } else if (condition == 'Partly cloudy' ||
      condition == 'Cloudy' ||
      condition == 'Overcast') {
    return Colors.blueGrey;
  } else if (condition == 'Mist' ||
      condition == 'Fog' ||
      condition == 'Freezing fog' ||
      condition == 'Haze' ||
      condition == 'Dust haze' ||
      condition == 'Smoky haze' ||
      condition == 'Smoke' ||
      condition == 'Smog' ||
      condition == 'Severe smog') {
    return Colors.grey;
  } else if (condition == 'Dust' ||
      condition == 'Blowing dust' ||
      condition == 'Dust storm' ||
      condition == 'Sandstorm' ||
      condition == 'Severe sandstorm' ||
      condition == 'Saharan dust') {
    return Colors.brown;
  } else if (condition == 'Patchy rain possible' ||
      condition == 'Patchy light rain' ||
      condition == 'Light rain' ||
      condition == 'Moderate rain at times' ||
      condition == 'Moderate rain' ||
      condition == 'Heavy rain at times' ||
      condition == 'Heavy rain' ||
      condition == 'Light rain shower' ||
      condition == 'Moderate or heavy rain shower' ||
      condition == 'Torrential rain shower' ||
      condition == 'Patchy light drizzle' ||
      condition == 'Light drizzle' ||
      condition == 'Freezing drizzle' ||
      condition == 'Heavy freezing drizzle' ||
      condition == 'Light freezing rain' ||
      condition == 'Moderate or heavy freezing rain') {
    return Colors.blue;
  } else if (condition == 'Patchy snow possible' ||
      condition == 'Blowing snow' ||
      condition == 'Blizzard' ||
      condition == 'Patchy light snow' ||
      condition == 'Light snow' ||
      condition == 'Patchy moderate snow' ||
      condition == 'Moderate snow' ||
      condition == 'Patchy heavy snow' ||
      condition == 'Heavy snow' ||
      condition == 'Light snow showers' ||
      condition == 'Moderate or heavy snow showers') {
    return Colors.lightBlue;
  } else if (condition == 'Patchy sleet possible' ||
      condition == 'Light sleet' ||
      condition == 'Moderate or heavy sleet' ||
      condition == 'Light sleet showers' ||
      condition == 'Moderate or heavy sleet showers' ||
      condition == 'Ice pellets' ||
      condition == 'Light showers of ice pellets' ||
      condition == 'Moderate or heavy showers of ice pellets') {
    return Colors.cyan;
  } else if (condition == 'Thundery outbreaks possible' ||
      condition == 'Patchy light rain with thunder' ||
      condition == 'Moderate or heavy rain with thunder' ||
      condition == 'Patchy light snow with thunder' ||
      condition == 'Moderate or heavy snow with thunder') {
    return Colors.deepPurple;
  } else if (condition == null) {
    return Colors.blue;
  } else {
    return Colors.blue;
  }
}
