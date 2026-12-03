# Weather App

A small Flutter app that shows the current weather for a city. It uses the free
[Open-Meteo](https://open-meteo.com/) API, so no API key is needed. State is
handled with Riverpod and network calls with Dio.

<p align="center">
  <img src="assets/icon/4-app_icon.png" width="120" alt="App icon">
</p>

<p>
  <img src="docs/screenshots/loading_state.png" width="240" alt="Loading">
  <img src="docs/screenshots/data_state.png" width="240" alt="Weather data">
  <img src="docs/screenshots/error_state.png" width="240" alt="Error state">
</p>

## Features

- Current temperature and wind speed from Open-Meteo
- City picker: Cairo, Amman, Riyadh, Dubai, London
- Loading, data and error states, with a Try again button
- Refresh button in the app bar
- Icon that changes with the temperature (hot, mild, cold)
- Custom app icon (sun behind a cloud), generated with `flutter_launcher_icons`

## Tech

- Flutter 3.24, Dart
- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) for state
- [dio](https://pub.dev/packages/dio) for HTTP
- No `setState` and no `FutureBuilder`: the UI reads providers with `ref.watch`

## Project structure

```
lib/
  main.dart                     app entry, ProviderScope
  models/                       Weather and City
  repo/weather_repo.dart        API calls (Dio)
  providers/providers.dart      Dio, repo, selected city and weather providers
  screens/weather_screen.dart   main screen
  widgets/                      city selector, temperature icon
test/                           unit and widget tests
```

`weatherProvider` watches `selectedCityProvider`, so the data reloads whenever
the city changes.

## Getting started

You need the Flutter SDK (3.24 or newer).

```bash
git clone https://github.com/mohame1aaaarh/weather-app-riverpod.git
cd weather-app-riverpod
flutter create .      # generates the platform folders (android, ios, web)
flutter pub get
dart run flutter_launcher_icons   # applies the app icon
flutter run
```

Run the tests:

```bash
flutter test
```

## Download

An Android build (arm64) is attached to the
[latest release](https://github.com/mohame1aaaarh/weather-app-riverpod/releases/latest).
The app needs an internet connection.

## Data source

Weather data comes from [Open-Meteo](https://open-meteo.com/) (current
temperature and wind speed by latitude and longitude).
