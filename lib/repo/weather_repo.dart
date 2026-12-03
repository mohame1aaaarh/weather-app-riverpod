import 'package:dio/dio.dart';

import '../models/weather.dart';

/// Talks to the real Open-Meteo API. No API key is needed.
class WeatherRepo {
  WeatherRepo(this._dio);

  final Dio _dio;

  static const String _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  /// Loads the current weather for the given coordinates.
  Future<Weather> getWeather(double latitude, double longitude) async {
    final Response<dynamic> response = await _dio.get<dynamic>(
      _baseUrl,
      queryParameters: <String, dynamic>{
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,wind_speed_10m',
      },
    );

    final dynamic data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Unexpected weather response');
    }

    return Weather.fromJson(data);
  }
}
