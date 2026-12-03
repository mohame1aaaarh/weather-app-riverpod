import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/providers.dart';

/// A row of city chips. Tapping one changes the selected city.
class CitySelector extends ConsumerWidget {
  const CitySelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final City selected = ref.watch(selectedCityProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: <Widget>[
        for (final City city in cities)
          ChoiceChip(
            label: Text(city.name),
            selected: city == selected,
            onSelected: (bool isSelected) {
              if (!isSelected) {
                return;
              }
              ref.read(selectedCityProvider.notifier).selectCity(city);
            },
          ),
      ],
    );
  }
}
