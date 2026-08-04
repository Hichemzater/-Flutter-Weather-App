class WeatherModels {
  final String cityName;
  final DateTime date;
  final String? image;
  final double temprature;
  final double maxtemp;
  final double mintemp;
  final String weatherCondition;

  WeatherModels({
    required this.cityName,
    required this.date,
    this.image,
    required this.temprature,
    required this.maxtemp,
    required this.mintemp,
    required this.weatherCondition,
  });
  factory WeatherModels.fromJson(json) {
    return WeatherModels(
      cityName: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      temprature: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      maxtemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      mintemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      weatherCondition:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
    );
  }
}
