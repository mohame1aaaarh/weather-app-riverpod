/// One weather reading for one city.
class Weather {
  const Weather({
    required this.temperature,
    required this.windSpeed,
  });

  /// Builds a [Weather] from the JSON returned by Open-Meteo.
  ///
  /// The values we need live inside the "current" object:
  /// {"current": {"temperature_2m": 22.4, "wind_speed_10m": 11.2}}
  factory Weather.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> current =
        json['current'] as Map<String, dynamic>;

    return Weather(
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
    );
  }

  /// Temperature in degrees Celsius.
  final double temperature;

  /// Wind speed in km/h.
  final double windSpeed;
}
