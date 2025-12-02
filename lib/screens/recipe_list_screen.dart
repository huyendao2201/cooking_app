import 'package:flutter/material.dart';
import '../data/mock_recipes.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

/// Màn hình chính - Hiển thị danh sách công thức nấu ăn
class RecipeListScreen extends StatelessWidget {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Công thức Nấu ăn'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: mockRecipes.length,
        itemBuilder: (context, index) {
          final recipe = mockRecipes[index];
          return RecipeCard(
            recipe: recipe,
            onTap: () {
              // Điều hướng đến màn hình chi tiết
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
