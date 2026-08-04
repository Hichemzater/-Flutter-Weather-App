import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubets/get_weather_cubit/get_weather_cubit.dart';

class SearcheView extends StatelessWidget {
  const SearcheView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search a City')),

      body: Padding(
        padding: const EdgeInsets.only(left: 28.0, right: 28),
        child: Center(
          child: TextField(
            onSubmitted: (value) async {
              var get_weather_cubit = BlocProvider.of<GetWeatherCubit>(context);
              Navigator.pop(context);
              get_weather_cubit.getweather(cityname: value);
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 30,
                horizontal: 20,
              ),
              label: Text('Search', style: TextStyle(fontSize: 20)),
              suffixIcon: Icon(Icons.search),
              hintText: 'Enter city name ',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}
