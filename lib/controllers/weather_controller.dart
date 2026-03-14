import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/weather_model.dart';
import '../services/weather_api_service.dart';
import '../services/location_service.dart';
import '../constants/app_constants.dart';

final weatherServiceProvider = Provider((ref) => WeatherApiService());
final locationServiceProvider = Provider((ref) => LocationService());

final weatherControllerProvider = StateNotifierProvider<WeatherController, AsyncValue<WeatherModel?>>((ref) {
  return WeatherController(
    ref.read(weatherServiceProvider),
    ref.read(locationServiceProvider),
  );
});

class WeatherController extends StateNotifier<AsyncValue<WeatherModel?>> {
  final WeatherApiService _weatherApi;
  final LocationService _locationService;

  WeatherController(this._weatherApi, this._locationService) : super(const AsyncValue.loading()) {
    getWeatherForCurrentLocation();
  }

  Future<void> getWeatherForCurrentLocation() async {
    state = const AsyncValue.loading();
    try {
      final position = await _locationService.getCurrentLocation();
      final cityName = await _locationService.getCityName(position.latitude, position.longitude);
      final weather = await _weatherApi.fetchWeather(position.latitude, position.longitude, cityName);
      
      // Cache data
      final box = Hive.box(AppConstants.weatherBox);
      await box.put(AppConstants.lastWeatherKey, weather);
      await box.put(AppConstants.lastCityKey, cityName);
      
      state = AsyncValue.data(weather);
    } catch (e, stack) {
      print('Error getting weather for current location: $e');
      print(stack);
      // Try to load from cache on error
      final weather = _loadFromCache();
      if (weather != null) {
        state = AsyncValue.data(weather);
      } else {
        state = AsyncValue.error(e, stack);
      }
    }
  }

  Future<void> getWeatherByCity(String city) async {
    state = const AsyncValue.loading();
    try {
      final locations = await _locationService.getCoordinatesFromCity(city);
      if (locations.isNotEmpty) {
        final loc = locations.first;
        final weather = await _weatherApi.fetchWeather(loc.latitude, loc.longitude, city);
        
        final box = Hive.box(AppConstants.weatherBox);
        await box.put(AppConstants.lastWeatherKey, weather);
        await box.put(AppConstants.lastCityKey, city);
        
        state = AsyncValue.data(weather);
      } else {
        state = AsyncValue.error('City not found', StackTrace.current);
      }
    } catch (e, stack) {
      print('Error getting weather by city ($city): $e');
      print(stack);
      state = AsyncValue.error(e, stack);
    }
  }

  WeatherModel? _loadFromCache() {
    final box = Hive.box(AppConstants.weatherBox);
    return box.get(AppConstants.lastWeatherKey) as WeatherModel?;
  }
}
