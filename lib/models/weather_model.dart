import 'package:hive/hive.dart';

part 'weather_model.g.dart';

@HiveType(typeId: 0)
class WeatherModel extends HiveObject {
  @HiveField(0)
  final String cityName;
  @HiveField(1)
  final double temp;
  @HiveField(2)
  final String condition;
  @HiveField(3)
  final String description;
  @HiveField(4)
  final String icon;
  @HiveField(5)
  final int humidity;
  @HiveField(6)
  final double windSpeed;
  @HiveField(7)
  final List<HourlyForecast> hourlyForecast;
  @HiveField(8)
  final List<DailyForecast> dailyForecast;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.condition,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.hourlyForecast,
    required this.dailyForecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json, String name) {
    final current = json['current'];
    final hourly = (json['hourly'] as List?)
        ?.take(24)
        .map((e) => HourlyForecast.fromJson(e))
        .toList() ?? [];
    final daily = (json['daily'] as List?)
        ?.map((e) => DailyForecast.fromJson(e))
        .toList() ?? [];

    return WeatherModel(
      cityName: name,
      temp: current['temp'].toDouble(),
      condition: current['weather'][0]['main'],
      description: current['weather'][0]['description'],
      icon: current['weather'][0]['icon'],
      humidity: current['humidity'],
      windSpeed: current['wind_speed'].toDouble(),
      hourlyForecast: hourly,
      dailyForecast: daily,
    );
  }

  factory WeatherModel.fromFreeTierJson(
      Map<String, dynamic> currentJson, Map<String, dynamic> forecastJson, String name) {
    // Current Weather
    final currentMain = currentJson['main'];
    final currentWeather = currentJson['weather'][0];
    final currentWind = currentJson['wind'];

    // Hourly Forecast (take first 8 items for 24 hours, as they are 3h intervals)
    final hourlyList = (forecastJson['list'] as List).take(8).map((e) {
      return HourlyForecast(
        dt: e['dt'],
        temp: e['main']['temp'].toDouble(),
        icon: e['weather'][0]['icon'],
        condition: e['weather'][0]['main'],
      );
    }).toList();

    // Daily Forecast (grouping 3h intervals into days)
    final dailyMap = <String, List<Map<String, dynamic>>>{};
    for (var item in forecastJson['list']) {
      final date = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000).toIso8601String().split('T')[0];
      if (!dailyMap.containsKey(date)) {
        dailyMap[date] = [];
      }
      dailyMap[date]!.add(item);
    }

    final dailyForecasts = dailyMap.entries.map((entry) {
      final items = entry.value;
      double minTemp = items[0]['main']['temp_min'].toDouble();
      double maxTemp = items[0]['main']['temp_max'].toDouble();
      String condition = items[items.length ~/ 2]['weather'][0]['main'];
      String icon = items[items.length ~/ 2]['weather'][0]['icon'];

      for (var item in items) {
        if (item['main']['temp_min'] < minTemp) minTemp = item['main']['temp_min'].toDouble();
        if (item['main']['temp_max'] > maxTemp) maxTemp = item['main']['temp_max'].toDouble();
      }

      return DailyForecast(
        dt: items[0]['dt'],
        minTemp: minTemp,
        maxTemp: maxTemp,
        icon: icon,
        condition: condition,
      );
    }).toList();

    return WeatherModel(
      cityName: name,
      temp: currentMain['temp'].toDouble(),
      condition: currentWeather['main'],
      description: currentWeather['description'],
      icon: currentWeather['icon'],
      humidity: currentMain['humidity'],
      windSpeed: currentWind['speed'].toDouble(),
      hourlyForecast: hourlyList,
      dailyForecast: dailyForecasts,
    );
  }
}

@HiveType(typeId: 1)
class HourlyForecast {
  @HiveField(0)
  final int dt;
  @HiveField(1)
  final double temp;
  @HiveField(2)
  final String icon;
  @HiveField(3)
  final String condition;

  HourlyForecast({
    required this.dt,
    required this.temp,
    required this.icon,
    required this.condition,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    return HourlyForecast(
      dt: json['dt'],
      temp: json['temp'].toDouble(),
      icon: json['weather'][0]['icon'],
      condition: json['weather'][0]['main'],
    );
  }
}

@HiveType(typeId: 2)
class DailyForecast {
  @HiveField(0)
  final int dt;
  @HiveField(1)
  final double minTemp;
  @HiveField(2)
  final double maxTemp;
  @HiveField(3)
  final String icon;
  @HiveField(4)
  final String condition;

  DailyForecast({
    required this.dt,
    required this.minTemp,
    required this.maxTemp,
    required this.icon,
    required this.condition,
  });

  factory DailyForecast.fromJson(Map<String, dynamic> json) {
    return DailyForecast(
      dt: json['dt'],
      minTemp: json['temp']['min'].toDouble(),
      maxTemp: json['temp']['max'].toDouble(),
      icon: json['weather'][0]['icon'],
      condition: json['weather'][0]['main'],
    );
  }
}
