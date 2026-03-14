import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/weather_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/weather_card.dart';
import '../widgets/hourly_forecast_widget.dart';
import '../widgets/weekly_forecast_widget.dart';
import '../widgets/loading_skeleton.dart';
import 'search_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  List<Color> _getBackgroundColors(String condition, bool isDarkMode) {
    condition = condition.toLowerCase();
    if (isDarkMode) {
      return [const Color(0xFF0F172A), const Color(0xFF1E293B)];
    }
    
    if (condition.contains('cloud')) {
      return [const Color(0xFF64748B), const Color(0xFF94A3B8)];
    } else if (condition.contains('rain') || condition.contains('drizzle')) {
      return [const Color(0xFF1E293B), const Color(0xFF334155)];
    } else if (condition.contains('thunderstorm')) {
      return [const Color(0xFF020617), const Color(0xFF1E293B)];
    } else if (condition.contains('clear')) {
      return [const Color(0xFF0EA5E9), const Color(0xFF38BDF8)];
    }
    return [const Color(0xFF3B82F6), const Color(0xFF60A5FA)]; // Default blue
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherControllerProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('SkyCast'),
        actions: [
          IconButton(
            icon: Icon(themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => ref.read(themeControllerProvider.notifier).toggleTheme(),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () {
              ref.read(weatherControllerProvider.notifier).getWeatherForCurrentLocation();
            },
          ),
        ],
      ),
      body: weatherAsync.when(
        data: (weather) {
          if (weather == null) {
            return const Center(child: Text('No weather data available'));
          }

          final bgColors = _getBackgroundColors(weather.condition, isDarkMode);

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: bgColors,
              ),
            ),
            child: RefreshIndicator(
              onRefresh: () => ref.read(weatherControllerProvider.notifier).getWeatherForCurrentLocation(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: kToolbarHeight + 40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: WeatherCard(weather: weather),
                    ),
                    const SizedBox(height: 10),
                    HourlyForecastWidget(hourly: weather.hourlyForecast),
                    WeeklyForecastWidget(daily: weather.dailyForecast),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        },
        loading: () => const LoadingSkeleton(),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 10),
              Text('Error: $err', textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () =>
                    ref.read(weatherControllerProvider.notifier).getWeatherForCurrentLocation(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
