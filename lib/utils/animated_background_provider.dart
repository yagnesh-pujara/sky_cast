import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'weather_animation.dart';

/// Centralised builder for the animated weather background.
///
/// Currently this returns a full‑screen Lottie animation fetched from the
/// network via [WeatherAnimation.getAnimation]. In the future we can extend
/// this to return a Rive animation when a local asset is available.
class AnimatedBackgroundProvider {
  static Widget build(String condition) {
    final url = WeatherAnimation.getAnimation(condition);
    return Lottie.network(
      url,
      fit: BoxFit.cover,
      repeat: true,
      // In case the network request fails we fall back to a simple container.
      errorBuilder: (_, __, ___) => const SizedBox.expand(
        child: ColoredBox(color: Colors.black12),
      ),
    );
  }
}
