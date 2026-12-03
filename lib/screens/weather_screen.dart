import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../providers/providers.dart';
import '../widgets/city_selector.dart';
import '../widgets/temperature_icon.dart';

/// The only screen of the app. It reads Riverpod providers, never setState.
class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final City city = ref.watch(selectedCityProvider);
    final AsyncValue<Weather> weather = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Weather'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => ref.invalidate(weatherProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: <Widget>[
              const CitySelector(),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: weather.when(
                    loading: () => const _LoadingView(),
                    error: (Object error, StackTrace stackTrace) => _ErrorView(
                      onRetry: () => ref.invalidate(weatherProvider),
                    ),
                    data: (Weather value) => _WeatherView(
                      city: city,
                      weather: value,
                      onRefresh: () => ref.invalidate(weatherProvider),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        CircularProgressIndicator(),
        SizedBox(height: 16),
        Text('Loading the weather…'),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Icon(Icons.cloud_off_rounded, size: 64, color: Colors.red),
        const SizedBox(height: 12),
        const Text(
          'Could not load the weather.',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Check your internet connection and try again.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Try again'),
        ),
      ],
    );
  }
}

class _WeatherView extends StatelessWidget {
  const _WeatherView({
    required this.city,
    required this.weather,
    required this.onRefresh,
  });

  final City city;
  final Weather weather;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          city.name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        TemperatureIcon(temperature: weather.temperature),
        const SizedBox(height: 8),
        Text(
          '${weather.temperature.toStringAsFixed(1)}°C',
          style: theme.textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Wind ${weather.windSpeed.toStringAsFixed(1)} km/h',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: onRefresh,
          icon: const Icon(Icons.refresh),
          label: const Text('Refresh'),
        ),
      ],
    );
  }
}
