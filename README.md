# 🌦️ SkyCast – Real-Time Weather Experience

SkyCast is a weather app built with Flutter. It pairs real-time data from OpenWeatherMap with a glassmorphic design, weather-driven backgrounds and smooth animations.

## ✨ Features

- **📍 Location-based weather**: Detects your current location (via `geolocator`) and resolves the city name (via `geocoding`).
- **🔍 City search**: Look up the weather for any city by name.
- **🕘 Recent searches**: Your last 5 searches are saved locally with Hive and can be deleted from the search screen.
- **🕒 Forecasts**:
  - **Next 24 hours** in 3-hour steps.
  - **5-day outlook** with daily min/max temperatures.
- **💎 Glassmorphic UI**: Frosted-glass cards and clean typography.
- **🌈 Dynamic backgrounds**: The background gradient and animation change with the current condition (clear, clouds, rain, thunderstorm, snow).
- **🎬 Animated weather icons**: Lottie animations for each condition.
- **🌙 Dark mode**: Follows the system theme by default, can be toggled manually, and the choice is saved with Hive.
- **📦 Offline fallback**: The last weather result is cached, so it is still shown when the location lookup or network request fails.
- **💀 Loading skeletons**: Shimmer placeholders while data loads.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK with Dart `^3.10.4` (see `pubspec.yaml`)
- An OpenWeatherMap API key ([free tier](https://openweathermap.org/api) works; the app uses the Current Weather and 5-day / 3-hour Forecast APIs)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yagnesh-pujara/sky_cast.git
   cd sky_cast
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Add your API key. `lib/constants/secrets.dart` is git-ignored, so create it yourself:
   ```dart
   // lib/constants/secrets.dart
   class Secrets {
     static const String weatherApiKey = 'YOUR_OPENWEATHERMAP_API_KEY';
   }
   ```
   `lib/constants/app_constants.dart` reads the key from this file. Do not commit it.
4. (Optional) Regenerate the Hive adapters after changing `lib/models/weather_model.dart`:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Run the app:
   ```bash
   flutter run
   ```

> Location access must be allowed on the device for current-location weather. If it is denied, you can still search by city.

## 📁 Project Structure

```
lib/
├── constants/    # API endpoints, Hive keys, secrets (git-ignored)
├── controllers/  # Riverpod controllers: weather, theme, recent searches
├── core/         # App theme (light & dark)
├── models/       # Weather models + generated Hive adapters
├── services/     # OpenWeatherMap API and location services
├── utils/        # Animated background and Lottie animation helpers
├── views/        # Home and search screens
├── widgets/      # Glass container, weather card, forecasts, loading skeleton
└── main.dart     # Hive setup and app entry point
```

## 🛠️ Tech Stack

- **State management**: [flutter_riverpod](https://pub.dev/packages/flutter_riverpod)
- **Local storage**: [hive](https://pub.dev/packages/hive) / [hive_flutter](https://pub.dev/packages/hive_flutter)
- **Networking**: [http](https://pub.dev/packages/http)
- **Location**: [geolocator](https://pub.dev/packages/geolocator), [geocoding](https://pub.dev/packages/geocoding)
- **Animations**: [lottie](https://pub.dev/packages/lottie)
- **Loading UI**: [shimmer](https://pub.dev/packages/shimmer)
- **Formatting**: [intl](https://pub.dev/packages/intl)
