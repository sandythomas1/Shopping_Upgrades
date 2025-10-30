import 'package:flutter/material.dart';

enum Categories {
  vegetables,
  fruit,
  meat,
  dairy,
  carbs,
  sweets,
  spices,
  convenience,
  hygiene,
  other
}

class Category {
  const Category(this.title, this.color);

  final String title;
  final Color color;
}

Categories categoryFromString(String input) {
  final normalized = input.trim().toLowerCase();

  for (final category in Categories.values) {
    final name = category.name.toLowerCase();
    if (name == normalized || name == normalized) {
      return category;
    }
  }
  throw Exception("not a category"); // or throw an error if you prefer
}
