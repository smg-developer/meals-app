import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/providers/meals_provider.dart';

enum Filters { gluttenFree, lactoseFree, vegetarian, vegan }

const kInitialFilters = {
  Filters.gluttenFree: false,
  Filters.lactoseFree: false,
  Filters.vegan: false,
  Filters.vegetarian: false,
};

class FiltersNotifier extends StateNotifier<Map<Filters, bool>> {
  FiltersNotifier()
    : super({
        Filters.gluttenFree: false,
        Filters.lactoseFree: false,
        Filters.vegan: false,
        Filters.vegetarian: false,
      });

  void setFilters(Map<Filters, bool> filters) {
    state = filters;
  }

  void setFilter(Filters filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filtersProvider =
    StateNotifierProvider<FiltersNotifier, Map<Filters, bool>>((ref) {
      return FiltersNotifier();
    });

// class FilteredMealsNotifier extends StateNotifier<List<Meal>> {
//   FilteredMealsNotifier() : super(dummyMeals);

//   void filterMeals(Map<Filters, bool> activeFilters) {
//     state = dummyMeals.where((item) {
//       bool retVal = true;
//       if (activeFilters[Filters.gluttenFree] == true &&
//           item.isGlutenFree == false) {
//         retVal = false;
//       }

//       if (activeFilters[Filters.lactoseFree] == true &&
//           item.isLactoseFree == false) {
//         retVal = false;
//       }

//       if (activeFilters[Filters.vegan] == true && item.isVegan == false) {
//         retVal = false;
//       }

//       if (activeFilters[Filters.vegetarian] == true &&
//           item.isVegetarian == false) {
//         retVal = false;
//       }

//       return retVal;
//     }).toList();
//   }
// }

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filtersProvider);
  return meals.where((item) {
    bool retVal = true;
    if (activeFilters[Filters.gluttenFree] == true &&
        item.isGlutenFree == false) {
      retVal = false;
    }

    if (activeFilters[Filters.lactoseFree] == true &&
        item.isLactoseFree == false) {
      retVal = false;
    }

    if (activeFilters[Filters.vegan] == true && item.isVegan == false) {
      retVal = false;
    }

    if (activeFilters[Filters.vegetarian] == true &&
        item.isVegetarian == false) {
      retVal = false;
    }

    return retVal;
  }).toList();
});
