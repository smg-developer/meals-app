import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  final String? selCategory;
  final List<Meal> mealsList;

  const MealsScreen({super.key, this.selCategory, required this.mealsList});

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (mealsList.isEmpty) {
      content = Center(
        child: Text(
          "No Meals available.",
          style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
        ),
      );
    } else {
      content = ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: mealsList.length,
        itemBuilder: (context, index) {
          return MealItem(meal: mealsList[index]);
        },
      );
    }

    print(mealsList);
    return selCategory == null
        ? content
        : Scaffold(
            appBar: AppBar(title: Text(selCategory!)),
            body: content,
          );
  }
}
