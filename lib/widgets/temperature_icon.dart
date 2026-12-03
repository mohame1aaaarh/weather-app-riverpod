import 'package:flutter/material.dart';

/// An icon that depends on the temperature.
class TemperatureIcon extends StatelessWidget {
  const TemperatureIcon({required this.temperature, super.key});

  final double temperature;

  @override
  Widget build(BuildContext context) {
    if (temperature >= 30) {
      return Icon(
        Icons.wb_sunny_rounded,
        size: 72,
        color: Colors.orange.shade700,
      );
    }
    if (temperature >= 15) {
      return Icon(
        Icons.thermostat_rounded,
        size: 72,
        color: Colors.green.shade600,
      );
    }
    return Icon(
      Icons.ac_unit_rounded,
      size: 72,
      color: Colors.blue.shade400,
    );
  }
}
