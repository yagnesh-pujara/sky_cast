# 🌦️ SkyCast – Premium Weather Experience

SkyCast is a visually stunning, immersive weather application built with Flutter. It combines real-time weather data with a high-end design aesthetic, featuring glassmorphism, dynamic backgrounds, and smooth animations.

## ✨ Features

- **💎 Premium Glassmorphic UI**: A modern design system using frosted-glass effects and sleek typography for a high-end feel.
- **🌈 Dynamic Weather Backgrounds**: The app's background automatically shifts its gradient based on the current weather condition (Sunny, Cloudy, Rain, Storms).
- **🌙 Full Dark Mode Support**: A beautifully crafted dark theme that respects system settings or can be toggled manually. Selection is persisted via Hive.
- **🕒 Detailed Forecasts**:
  - **24-Hour Hourly Forecast**: Stay prepared with hour-by-hour temperature and condition changes.
  - **7-Day Weekly Outlook**: Plan your week with a comprehensive 7-day weather breakdown.
- **🔍 Recent Search History**: Quickly access your last 5 searches. History is persistent and can be managed (deleted) from the search interface.
- **🎬 Animated Weather Icons**: Integrated Lottie animations that bring weather conditions to life.
- **🛡️ Robust Error Handling**: Graceful handling of network failures and location permission issues with descriptive console logging.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- An OpenWeatherMap API Key ([Free tier](https://openweathermap.org/api))

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/sky_cast.git
   ```
2. Navigate to the project directory:
   ```bash
   cd sky_cast
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Add your API Key:
   Open `lib/constants/app_constants.dart` and replace the `apiKey` value with your OpenWeatherMap API key.

5. Run the app:
   ```bash
   flutter run
   ```

## 🛠️ Tech Stack

- **State Management**: [Riverpod](https://riverpod.dev/)
- **Local Database**: [Hive](https://hivedb.dev/)
- **Animations**: [Lottie](https://lottiefiles.com/lottie-player)
- **Formatting**: [Intl](https://pub.dev/packages/intl)
- **Networking**: [http](https://pub.dev/packages/http)
