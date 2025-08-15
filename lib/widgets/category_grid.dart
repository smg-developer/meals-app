import 'package:flutter/material.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals_screen.dart';

class CategoryGrid extends StatelessWidget {
  final Category category;
  //final List<Meal> meals;
  final Function selectCategotyFunction;
  const CategoryGrid({
    super.key,
    required this.category,
    required this.selectCategotyFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: Theme.of(context).primaryColor,
        onTap: () {
          selectCategotyFunction(context, category);
          //new MealsScreen(selCategory: category.title, mealsList: meals);
        },
        child: Container(
          padding: EdgeInsets.all(10),
          //margin: EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: category.color, style: BorderStyle.solid),
            gradient: LinearGradient(
              colors: [
                category.color.withValues(alpha: 0.55),
                category.color.withValues(alpha: 0.99),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Text(
            category.title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}
