// lib/widgets/meal_item.dart
import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/data/dummy_data.dart'; // ini penting!

class MealItem extends StatefulWidget {
  final Meal meal;
  const MealItem({super.key, required this.meal});

  @override
  State<MealItem> createState() => _MealItemState();
}

class _MealItemState extends State<MealItem> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = favoriteMeals.contains(widget.meal);
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorite) {
        favoriteMeals.remove(widget.meal);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.meal.title} dihapus dari favorit')),
        );
      } else {
        favoriteMeals.add(widget.meal);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.meal.title} ditambahkan ke favorit!')),
        );
      }
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Column(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  widget.meal.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    Text(
                      widget.meal.title,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _InfoRow(icon: Icons.schedule, text: '${widget.meal.duration} min'),
                        _InfoRow(icon: Icons.work_outline, text: _capitalize(widget.meal.complexity.name)),
                        _InfoRow(icon: Icons.attach_money, text: _capitalize(widget.meal.affordability.name)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Tombol Hati
          Positioned(
            top: 8,
            right: 8,
            child: CircleAvatar(
              backgroundColor: Colors.black54,
              child: IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: _toggleFavorite,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) => s[0].toUpperCase() + s.substring(1);
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.amber),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}