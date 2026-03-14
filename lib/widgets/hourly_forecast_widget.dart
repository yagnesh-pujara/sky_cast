import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/weather_model.dart';
import 'glass_container.dart';

class HourlyForecastWidget extends StatelessWidget {
  final List<HourlyForecast> hourly;

  const HourlyForecastWidget({super.key, required this.hourly});

  @override
  Widget build(BuildContext context) {
    if (hourly.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(25, 30, 20, 15),
          child: Text(
            'Hourly Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 170,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            itemCount: hourly.length,
            itemBuilder: (context, index) {
              final forecast = hourly[index];
              return GlassContainer(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                borderRadius: 20,
                opacity: 0.1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat('ha').format(
                        DateTime.fromMillisecondsSinceEpoch(forecast.dt * 1000),
                      ),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Image.network(
                      'https://openweathermap.org/img/wn/${forecast.icon}@2x.png',
                      width: 45,
                      height: 45,
                      errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.wb_cloudy_rounded, color: Colors.white60, size: 30),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${forecast.temp.round()}°',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
