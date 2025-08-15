import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals_screen.dart';
import 'package:meals/widgets/category_grid.dart';

class CategoriesScreen extends StatefulWidget {
  final List<Meal> availableMeals;
  CategoriesScreen({super.key, required this.availableMeals});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3000),
      lowerBound: 0,
      upperBound: 1,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _animationController.dispose();
  }

  void _selectCategory(BuildContext ctx, Category category) {
    List<Meal> mList = widget.availableMeals.where((item) {
      return item.categories.contains(category.id);
    }).toList();
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (context) {
          return MealsScreen(selCategory: category.title, mealsList: mList);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      child: GridView.builder(
        padding: EdgeInsets.all(24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          childAspectRatio: 3 / 2,
          mainAxisSpacing: 10,
        ),
        itemCount: availableCategories.length,
        itemBuilder: (context, index) {
          //print(mList);
          return CategoryGrid(
            category: availableCategories[index],
            selectCategotyFunction: _selectCategory,
          );
        },
      ),
      builder: (context, child) {
        return SlideTransition(
          position: Tween(begin: Offset(0, 0.7), end: Offset(0, 0)).animate(
            CurvedAnimation(
              parent: _animationController,
              curve: Curves.bounceIn,
            ),
          ),
          child: child,
        );
      },
    );
  }
}
