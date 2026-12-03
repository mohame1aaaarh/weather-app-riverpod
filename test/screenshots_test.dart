// Renders the two screenshots the assignment asks for (loading state and
// data state) without a phone or an emulator.
//
// Run:  flutter test --update-goldens test/screenshots_test.dart
//
// The PNGs land in test/goldens/.
//
// The data screenshot uses the real Open-Meteo response for Cairo, saved in
// test/fixtures/cairo_response.json, so the numbers on screen are real API
// values and the test does not need the network.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/providers.dart';

/// The test renderer only ships a placeholder font, which draws boxes instead
/// of letters. Load the real Roboto and Material Icons fonts from the Flutter
/// SDK cache so the screenshots look like the app on a phone.
Future<void> _loadRealFonts() async {
  const String fontDir = '/tmp/flutter/bin/cache/artifacts/material_fonts';

  final FontLoader roboto = FontLoader('Roboto');
  for (final String file in <String>[
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    final File fontFile = File('$fontDir/$file');
    if (fontFile.existsSync()) {
      roboto.addFont(
        Future<ByteData>.value(fontFile.readAsBytesSync().buffer.asByteData()),
      );
    }
  }
  await roboto.load();

  final File iconFile = File('$fontDir/MaterialIcons-Regular.otf');
  if (iconFile.existsSync()) {
    final FontLoader icons = FontLoader('MaterialIcons');
    icons.addFont(
      Future<ByteData>.value(iconFile.readAsBytesSync().buffer.asByteData()),
    );
    await icons.load();
  }
}

void _usePhoneScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2160);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
}

Weather _cairoWeather() {
  final String raw =
      File('test/fixtures/cairo_response.json').readAsStringSync();
  return Weather.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}

void main() {
  setUpAll(_loadRealFonts);

  testWidgets('screenshot: loading state', (WidgetTester tester) async {
    _usePhoneScreen(tester);

    final Completer<Weather> never = Completer<Weather>();

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          weatherProvider.overrideWith((Ref ref) => never.future),
        ],
        child: const WeatherApp(),
      ),
    );
    // Step into the spinner animation so the arc is visible in the still.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await expectLater(
      find.byType(WeatherApp),
      matchesGoldenFile('goldens/loading_state.png'),
    );
  });

  testWidgets('screenshot: error state', (WidgetTester tester) async {
    _usePhoneScreen(tester);

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          weatherProvider.overrideWith(
            (Ref ref) async => throw Exception('offline'),
          ),
        ],
        child: const WeatherApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await expectLater(
      find.byType(WeatherApp),
      matchesGoldenFile('goldens/error_state.png'),
    );
  });

  testWidgets('screenshot: data state', (WidgetTester tester) async {
    _usePhoneScreen(tester);

    final Weather weather = _cairoWeather();

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          weatherProvider.overrideWith((Ref ref) async => weather),
        ],
        child: const WeatherApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await expectLater(
      find.byType(WeatherApp),
      matchesGoldenFile('goldens/data_state.png'),
    );
  });
}
