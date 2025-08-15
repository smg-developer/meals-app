import 'package:flutter/material.dart';

class MealDetailSteps extends StatelessWidget {
  final List<String> steps;
  const MealDetailSteps({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Steps',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),

        //Text(steps[0]),
        ListView.builder(
          padding: EdgeInsets.all(20),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          //physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Text(
              steps[index],
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            );
          },
          itemCount: steps.length,
        ),
      ],
    );
  }
}
