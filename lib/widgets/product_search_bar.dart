import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class ProductSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const ProductSearchBar({
    super.key,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search products...',
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.textSecondary,
        ),
        suffixIcon: IconButton(
          onPressed: onClear,
          icon: const Icon(Icons.close),
        ),
      ),
    );
  }
}