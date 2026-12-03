import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/widgets/temperature_icon.dart';

void main() {
  test('Weather.fromJson reads the values inside "current"', () {
    final Weather weather = Weather.fromJson(<String, dynamic>{
      'latitude': 30.0,
      'longitude': 31.25,
      'current': <String, dynamic>{
        'time': '2026-12-02T14:00',
        'temperature_2m': 22,
        'wind_speed_10m': 11.2,
      },
    });

    expect(weather.temperature, 22.0);
    expect(weather.windSpeed, 11.2);
  });

  testWidgets('TemperatureIcon shows the sun when it is hot', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: TemperatureIcon(temperature: 35)),
    );

    expect(find.byIcon(Icons.wb_sunny_rounded), findsOneWidget);
  });

  testWidgets('TemperatureIcon shows a snowflake when it is cold', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: TemperatureIcon(temperature: 8)),
    );

    expect(find.byIcon(Icons.ac_unit_rounded), findsOneWidget);
  });
}
