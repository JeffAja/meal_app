import 'package:flutter/material.dart';
import 'package:meal_app/models/category.dart';
import 'package:meal_app/models/meal.dart';

const availableCategories = [
  Category(
    id: 'c1',
    title: 'Chicken Katsu',
    color: Colors.purple,
  ),
  Category(
    id: 'c2',
    title: 'Chicken Teriyaki',
    color: Colors.red,
  ),
  Category(
    id: 'c3',
    title: 'Fried Chicken',
    color: Colors.blue,
  ),
  Category(
    id: 'c4',
    title: 'Iced Tea',
    color: Colors.deepPurple,
  ),
  Category(
    id: 'c5',
    title: 'Salad',
    color: Colors.green,
  ),
  Category(
    id: 'c6',
    title: 'Dessert',
    color: Colors.orange,
  ),
  Category(
    id: 'c7',
    title: 'Breakfast',
    color: Colors.teal,
  ),
  Category(
    id: 'c8',
    title: 'Indian Food',
    color: Colors.brown,
  ),
  Category(
    id: 'c9',
    title: 'Fine Dessert',
    color: Colors.pink,
  ),
  Category(
    id: 'c10',
    title: 'Healthy Menu',
    color: Colors.lightGreen,
  ),
];

const dummyMeals = [
  Meal(
    id: 'm1',
    categories: ['c1', 'c2'],
    title: 'Spaghetti with Tomato Sauce',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg/800px-Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg',
    duration: 20,
    ingredients: [
      '4 Tomatoes',
      '1 Tablespoon of Olive Oil',
      '1 Onion',
      '250g Spaghetti',
      'Spices',
      'Cheese (optional)'
    ],
    steps: [
      'Cut the tomatoes and onion.',
      'Boil salted water.',
      'Cook spaghetti 10–12 minutes.',
      'Heat oil and cook onion.',
      'Add tomatoes and spices.',
      'Mix with spaghetti.',
      'Add cheese if desired.',
    ],
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
  Meal(
    id: 'm2',
    categories: ['c2'],
    title: 'Toast Hawaii',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://cdn.pixabay.com/photo/2018/07/11/21/51/toast-3532016_1280.jpg',
    duration: 10,
    ingredients: [
      '1 Slice White Bread',
      '1 Slice Ham',
      '1 Slice Pineapple',
      '1-2 Slices Cheese',
      'Butter'
    ],
    steps: [
      'Butter bread.',
      'Add ham, pineapple, cheese.',
      'Bake 10 minutes at 200°C.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),
  Meal(
    id: 'm3',
    categories: ['c2', 'c3'],
    title: 'Classic Hamburger',
    affordability: Affordability.pricey,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2014/10/23/18/05/burger-500054_1280.jpg',
    duration: 45,
    ingredients: [
      '300g Beef',
      '1 Tomato',
      '1 Cucumber',
      '1 Onion',
      'Ketchup',
      '2 Buns'
    ],
    steps: [
      'Form patties.',
      'Cook 4 minutes per side.',
      'Toast buns 1 minute.',
      'Assemble burger.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),
  Meal(
    id: 'm4',
    categories: ['c4'],
    title: 'Wiener Schnitzel',
    affordability: Affordability.luxurious,
    complexity: Complexity.challenging,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/03/31/19/29/schnitzel-3279045_1280.jpg',
    duration: 60,
    ingredients: [
      '8 Veal Cutlets',
      '4 Eggs',
      'Bread Crumbs',
      'Flour',
      'Butter',
      'Vegetable Oil',
      'Salt',
      'Lemon'
    ],
    steps: [
      'Tenderize meat.',
      'Coat with flour → egg → crumbs.',
      'Fry in hot oil.',
      'Serve with lemon.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),
  Meal(
    id: 'm5',
    categories: ['c5', 'c10'],
    title: 'Salad with Smoked Salmon',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2016/10/25/13/29/smoked-salmon-salad-1768890_1280.jpg',
    duration: 15,
    ingredients: [
      'Arugula',
      'Lettuce',
      'Parsley',
      'Fennel',
      'Smoked Salmon',
      'Mustard',
      'Vinegar',
      'Olive Oil'
    ],
    steps: [
      'Cut vegetables.',
      'Dice salmon.',
      'Make dressing.',
      'Mix everything.'
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),
  Meal(
    id: 'm6',
    categories: ['c6'],
    title: 'Delicious Orange Mousse',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/05/01/05/18/pastry-2274750_1280.jpg',
    duration: 240,
    ingredients: [
      'Gelatine',
      'Orange Juice',
      'Sugar',
      'Yoghurt',
      'Cream',
      'Orange Peel',
    ],
    steps: [
      'Dissolve gelatine.',
      'Add juice & sugar.',
      'Mix with yoghurt.',
      'Chill.',
      'Add whipped cream.',
      'Chill again.'
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),
  Meal(
    id: 'm7',
    categories: ['c7'],
    title: 'Pancakes',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/07/10/21/23/pancake-3529653_1280.jpg',
    duration: 20,
    ingredients: [
      'Flour',
      'Baking Powder',
      'Salt',
      'Sugar',
      'Milk',
      'Egg',
      'Butter',
    ],
    steps: [
      'Mix dry ingredients.',
      'Add milk, egg, butter.',
      'Cook on pan.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),
  Meal(
    id: 'm8',
    categories: ['c8'],
    title: 'Indian Chicken Curry',
    affordability: Affordability.pricey,
    complexity: Complexity.challenging,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/06/18/16/05/indian-food-3482749_1280.jpg',
    duration: 35,
    ingredients: [
      'Chicken',
      'Onion',
      'Garlic',
      'Ginger',
      'Spices',
      'Coconut Milk',
    ],
    steps: [
      'Cook chicken.',
      'Blend onion, garlic, ginger.',
      'Add spices.',
      'Add coconut milk.'
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),
  Meal(
    id: 'm9',
    categories: ['c9'],
    title: 'Chocolate Souffle',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2014/08/07/21/07/souffle-412785_1280.jpg',
    duration: 45,
    ingredients: [
      'Butter',
      'Sugar',
      'Dark Chocolate',
      'Flour',
      'Milk',
      'Salt',
      'Eggs',
    ],
    steps: [
      'Prepare ramekins.',
      'Melt chocolate.',
      'Cook flour + milk.',
      'Mix all ingredients.',
      'Bake 12–15 minutes.'
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),
  Meal(
    id: 'm10',
    categories: ['c2', 'c5', 'c10'],
    title: 'Asparagus Salad with Tomatoes',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/04/09/18/26/asparagus-3304997_1280.jpg',
    duration: 30,
    ingredients: [
      'Green Asparagus',
      'Pine Nuts',
      'Cherry Tomatoes',
      'Salad',
      'Olive Oil',
    ],
    steps: [
      'Cut asparagus.',
      'Cook until tender.',
      'Mix with tomatoes.',
      'Add dressing.'
    ],
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
];
