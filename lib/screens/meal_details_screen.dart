import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/providers/favourites_provider.dart';
import 'package:meals/widgets/meal_detail_ingredients.dart';
import 'package:meals/widgets/meal_detail_steps.dart';

class MealDetailsScreen extends ConsumerWidget {
  final Meal meal;
  const MealDetailsScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMealFavourite = ref.watch(favouritesProvider).contains(meal);
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.5, end: 1.0).animate(animation),
                  child: child,
                );
              },
              child: Icon(
                isMealFavourite ? Icons.star : Icons.star_border,
                key: Key(isMealFavourite ? 'true' : 'false'),
              ),
            ),
            onPressed: () {
              final wasAdded = ref
                  .read(favouritesProvider.notifier)
                  .toggleMealFavouriteStatus(meal);
              ScaffoldMessenger.of(context).clearSnackBars();

              if (wasAdded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Meal added as favourite.')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Meal removed from favourites.')),
                );
              }
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          //mainAxisSize: MainAxisSize.max,
          children: [
            Hero(
              tag: meal.id,
              child: Image.network(
                meal.imageUrl,
                fit: BoxFit.cover,
                height: 300,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 14),
            MealDetailIngredients(ingredients: meal.ingredients),
            const SizedBox(height: 14),
            MealDetailSteps(steps: meal.steps),
          ],
        ),
      ),
    );
  }
}
