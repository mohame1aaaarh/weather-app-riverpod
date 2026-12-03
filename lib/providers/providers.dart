import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

/// One Dio instance for the whole app.
final Provider<Dio> dioProvider = Provider<Dio>((ref) => Dio());

/// The repository, built on top of [dioProvider].
final Provider<WeatherRepo> weatherRepoProvider =
    Provider<WeatherRepo>((ref) => WeatherRepo(ref.watch(dioProvider)));

/// Holds the city the user selected. Cairo is the starting city.
class CityNotifier extends Notifier<City> {
  @override
  City build() => cities.first;

  void selectCity(City city) {
    state = city;
  }
}

final NotifierProvider<CityNotifier, City> selectedCityProvider =
    NotifierProvider<CityNotifier, City>(CityNotifier.new);

/// The current weather of the selected city.
///
/// Because it watches [selectedCityProvider], Riverpod re-runs this provider
/// by itself whenever the city changes, so the UI never calls the API directly.
final FutureProvider<Weather> weatherProvider = FutureProvider<Weather>(
  (ref) async {
    final City city = ref.watch(selectedCityProvider);
    final WeatherRepo repo = ref.watch(weatherRepoProvider);

    return repo.getWeather(city.latitude, city.longitude);
  },
);
