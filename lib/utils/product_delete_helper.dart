import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../providers/product_provider.dart';

Future<void> confirmDelete(
  BuildContext context,
  ProductProvider provider,
  ProductModel product,
) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete Product?'),
      content: Text(
        'Are you sure you want to delete ${product.title}?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text(
            'Delete',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );

  if (confirm != true || !context.mounted) return;

  final result = await provider.deleteProduct(product.id);

  if (!context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        result != null
            ? 'Product deleted successfully'
            : provider.operationError ?? 'Delete failed',
      ),
    ),
  );
}