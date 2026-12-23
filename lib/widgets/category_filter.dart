import 'package:flutter/material.dart';

import '../models/product_category_model.dart';
import '../core/constants/app_colors.dart';

class CategoryFilter extends StatelessWidget {
  final List<ProductCategoryModel> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  const CategoryFilter({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _categoryChip(
            label: 'All',
            value: null,
          ),
          ...categories.map(
            (category) => _categoryChip(
              label: category.name,
              value: category.slug,
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip({
    required String label,
    required String? value,
  }) {
    final selected = selectedCategory == value;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(value),
        selectedColor: AppColors.primary,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        side: const BorderSide(color: AppColors.border),
      ),
    );
  }
}