import 'package:flutter/material.dart';

class ProductSortMenu extends StatelessWidget {
  final ValueChanged<String> onSelected;

  const ProductSortMenu({
    super.key,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Sort products',
      icon: const Icon(Icons.sort),
      onSelected: onSelected,
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: 'price_asc',
          child: Text('Price: Low to High'),
        ),
        PopupMenuItem(
          value: 'price_desc',
          child: Text('Price: High to Low'),
        ),
        PopupMenuItem(
          value: 'title_asc',
          child: Text('Title: A to Z'),
        ),
        PopupMenuItem(
          value: 'rating_desc',
          child: Text('Rating: High to Low'),
        ),
      ],
    );
  }
}