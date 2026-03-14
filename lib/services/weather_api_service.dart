import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../constants/app_constants.dart';

class WeatherApiService {
  final http.Client client;

  WeatherApiService({http.Client? client}) : client = client ?? http.Client();

  Future<WeatherModel> fetchWeather(double lat, double lon, String cityName) async {
    try {
      final currentUrl = Uri.parse(
          '${AppConstants.baseUrl}?lat=$lat&lon=$lon&appid=${AppConstants.apiKey}&units=metric');
      final forecastUrl = Uri.parse(
          '${AppConstants.forecastUrl}?lat=$lat&lon=$lon&appid=${AppConstants.apiKey}&units=metric');

      final currentResponse = await client.get(currentUrl);
      final forecastResponse = await client.get(forecastUrl);

      if (currentResponse.statusCode == 200 && forecastResponse.statusCode == 200) {
        final currentJson = jsonDecode(currentResponse.body);
        final forecastJson = jsonDecode(forecastResponse.body);
        return WeatherModel.fromFreeTierJson(currentJson, forecastJson, cityName);
      } else {
        final errorMessage = 'Failed to load weather data. '
            'Current: ${currentResponse.statusCode}, Forecast: ${forecastResponse.statusCode}';
        print('Error fetching weather: $errorMessage');
        if (currentResponse.statusCode != 200) print('Current Body: ${currentResponse.body}');
        if (forecastResponse.statusCode != 200) print('Forecast Body: ${forecastResponse.body}');
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('Exception in fetchWeather: $e');
      rethrow;
    }
  }

  Future<List<String>> getCitySuggestions(String query) async {
    try {
      final url = Uri.parse(
          'https://api.openweathermap.org/geo/1.0/direct?q=$query&limit=5&appid=${AppConstants.apiKey}');
      
      final response = await client.get(url);
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => "${e['name']}, ${e['country']}").toList();
      } else {
        print('Error getting city suggestions: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception in getCitySuggestions: $e');
    }
    return [];
  }
}
