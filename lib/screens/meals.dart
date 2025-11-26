import 'package:flutter/material.dart';
import 'package:meal_app/data/dummy_data.dart';
import 'package:meal_app/models/category.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  final Category? category;

  const MealsScreen({super.key, this.category});

  @override
  Widget build(BuildContext context) {
    final List<Meal> meals = category == null
        ? dummyMeals                                          // ini yang benar
        : dummyMeals.where((meal) => meal.categories.contains(category!.id)).toList();

    final String title = category?.title ?? 'All Meals';

    if (meals.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.sentiment_dissatisfied, size: 80, color: const Color.fromARGB(255, 141, 206, 155)),
              const SizedBox(height: 16),
              Text(
                'No meals found!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Try selecting a different category.',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: const Color.fromARGB(179, 15, 255, 51),
                    ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: meals.length,
        itemBuilder: (ctx, index) => MealItem(meal: meals[index]),
      ),
    );
  }
}