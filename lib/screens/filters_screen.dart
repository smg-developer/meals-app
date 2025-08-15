import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meals/providers/filters_provider.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filtersProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Filters')),

      body: Column(
        children: [
          SwitchListTile(
            // tileColor: ,
            value: activeFilters[Filters.gluttenFree]!,
            onChanged: (isActive) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filters.gluttenFree, isActive);
            },
            title: Text(
              "Glutten-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            subtitle: Text(
              "Only inclde glutten-free meals",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
          ),

          SwitchListTile(
            // tileColor: ,
            value: activeFilters[Filters.vegan]!,
            onChanged: (isActive) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filters.vegan, isActive);
            },
            title: Text(
              "Vegan",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            subtitle: Text(
              "Only inclde vegan meals",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
          ),

          SwitchListTile(
            // tileColor: ,
            value: activeFilters[Filters.vegetarian]!,
            onChanged: (isActive) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filters.vegetarian, isActive);
            },
            title: Text(
              "Vegetarian",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            subtitle: Text(
              "Only inclde pure vegetarian meals",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
          ),

          SwitchListTile(
            // tileColor: ,
            value: activeFilters[Filters.lactoseFree]!,
            onChanged: (isActive) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filters.lactoseFree, isActive);
            },
            title: Text(
              "Lactose-free",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            subtitle: Text(
              "Only inclde lactose-free meals",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            // activeColor: Theme.of(context).colorScheme.onSecondary,
          ),
        ],
      ),
    );
  }
}
