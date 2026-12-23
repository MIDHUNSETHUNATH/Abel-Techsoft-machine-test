import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class AppEmpty extends StatelessWidget {
  final String message;
  final VoidCallback? onReset;

  const AppEmpty({
    super.key,
    required this.message,
    this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.inventory_2_outlined,
            size: 60,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
          if (onReset != null) ...[
            const SizedBox(height: 16),
            TextButton(
              onPressed: onReset,
              child: const Text('Clear filters'),
            ),
          ],
        ],
      ),
    );
  }
}