import 'package:flutter/material.dart';

class MealDetailIngredients extends StatelessWidget {
  final List<String> ingredients;
  const MealDetailIngredients({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Ingredients',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        ListView.builder(
          padding: EdgeInsets.all(20),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          //physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Text(
              ingredients[index],
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            );
          },
          itemCount: ingredients.length,
        ),
      ],
    );
  }
}
