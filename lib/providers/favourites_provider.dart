import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/models/meal.dart';

class FavouritesMealNotifier extends StateNotifier<List<Meal>> {
  final List<Meal> favouriteMeals = [];
  FavouritesMealNotifier() : super([]);

  bool toggleMealFavouriteStatus(Meal meal) {
    final mealIsFav = state.contains(meal);

    if (mealIsFav) {
      state = state.where((item) => item.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favouritesProvider =
    StateNotifierProvider<FavouritesMealNotifier, List<Meal>>((ref) {
      return FavouritesMealNotifier();
    });
