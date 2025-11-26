import 'package:flutter/material.dart';
import 'package:meal_app/data/dummy_data.dart';
import 'package:meal_app/widgets/meal_item.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (favoriteMeals.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star_border, size: 100, color: Colors.amber),
            SizedBox(height: 24),
            Text(
              'Belum ada makanan favorit',
              style: TextStyle(fontSize: 22, color: Colors.white70),
            ),
            SizedBox(height: 8),
            Text(
              'Tap ikon hati untuk menambahkan',
              style: TextStyle(color: Colors.white60),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: favoriteMeals.length,
      itemBuilder: (ctx, index) => MealItem(meal: favoriteMeals[index]),
    );
  }
}