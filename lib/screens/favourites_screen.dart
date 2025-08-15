import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';

class FavouritesScreen extends StatelessWidget {
  final List<Meal> favouriteMeals;
  const FavouritesScreen({super.key, required this.favouriteMeals});

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (favouriteMeals.isEmpty) {
      content = Center(
        child: Text(
          "No favourite meals yet!",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
      );
    } else {
      content = ListView.builder(
        itemBuilder: (context, index) {
          return Text(favouriteMeals[index].title);
        },
      );
    }

    return Scaffold(
      //appBar: AppBar(title: Text("Favourites")),
      body: content,
    );
  }
}
