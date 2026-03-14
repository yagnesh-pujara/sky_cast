class WeatherAnimation {
  static String getAnimation(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('cloud')) {
      return 'https://lottie.host/505373a0-8e12-4c2f-b88c-6663f7d14d2e/6J7p8k8R1O.json'; // Cloudy
    } else if (condition.contains('rain') || condition.contains('drizzle')) {
      return 'https://lottie.host/7c6f092d-9e66-4e5a-8b0d-669502690d7c/6O7p8k8R1O.json'; // Rain
    } else if (condition.contains('thunderstorm')) {
      return 'https://lottie.host/8164b1d9-1b54-4229-5776-69c6762354aR/L1vL1v9k9A.json'; // Thunderstorm
    } else if (condition.contains('snow')) {
      return 'https://lottie.host/2d5d6d3c-bd3c-3c4d-5e6f-7a8b9c0d1e2f/snow.json'; // Snow (placeholder for snow)
    } else if (condition.contains('clear')) {
      return 'https://lottie.host/7905a5a2-c361-460b-8534-117565c7f8a9/6T9x9B3X8f.json'; // Sunny
    } else {
      return 'https://lottie.host/505373a0-8e12-4c2f-b88c-6663f7d14d2e/6J7p8k8R1O.json'; // Default to cloudy
    }
  }
}
