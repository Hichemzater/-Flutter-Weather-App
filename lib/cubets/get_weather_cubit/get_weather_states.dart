import 'package:weather_app/models/weather_models.dart';

class WeatherStatesGeneral {}

class WeatherInitialState extends WeatherStatesGeneral {}

class WeatherLoadingStates extends WeatherStatesGeneral {
  final WeatherModels weatherModels;

  WeatherLoadingStates({required this.weatherModels});
}

class WeatherFailurStates extends WeatherStatesGeneral {
  final String errorMessage;

  WeatherFailurStates({required this.errorMessage});
}
