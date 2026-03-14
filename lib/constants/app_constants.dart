import 'secrets.dart';

class AppConstants {
  static const String apiKey = Secrets.weatherApiKey;
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  static const String forecastUrl = 'https://api.openweathermap.org/data/2.5/forecast';
  static const String geocodingUrl = 'https://api.openweathermap.org/geo/1.0/reverse';

  static const String weatherBox = 'weather_box';
  static const String lastCityKey = 'last_city';
  static const String lastWeatherKey = 'last_weather';
  static const String recentSearchesKey = 'recent_searches';
}
