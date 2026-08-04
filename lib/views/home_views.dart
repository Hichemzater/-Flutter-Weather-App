import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/screen/PrincipalScreen.dart';
// import 'package:weather_app/screen/PrincipalScreen.dart';
// import 'package:weather_app/screen/PrincipalScreen.dart';
import 'package:weather_app/screen/WeatherInfo.dart';
import 'package:weather_app/views/searche_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: getThemeColor(
          context.watch<GetWeatherCubit>().weatherModels?.weatherCondition,
        ),
        title: Text('Weather app ', style: TextStyle(color: Colors.white)),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SearcheView();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
            color: Colors.white,
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherStatesGeneral>(
        builder: (context, state) {
          if (state is WeatherInitialState) {
            return NoWeatherBody();
          } else if (state is WeatherLoadingStates) {
            return Weatherinfo(weather: state.weatherModels);
          } else {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Oops! There is an error. Please note that:'),
                  Text('1- There is an error in the city name.'),
                  Text(
                    '2- There is a problem with the application. Please try again later.',
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
