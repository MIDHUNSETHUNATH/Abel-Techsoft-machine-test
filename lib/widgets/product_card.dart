
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../core/constants/app_colors.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;

        // Responsive sizing
        final isSmall = cardWidth < 170;
        final isLarge = cardWidth > 260;

        final imagePadding = isSmall ? 8.0 : 12.0;
        final contentPadding = isSmall ? 8.0 : 12.0;
        final titleSize = isSmall ? 12.0 : isLarge ? 16.0 : 14.0;
        final priceSize = isSmall ? 13.0 : isLarge ? 19.0 : 16.0;
        final actionSize = isSmall ? 30.0 : 34.0;

        return InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product image
                Expanded(
                  flex: 6,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CachedNetworkImage(
                          imageUrl: product.thumbnail,
                          fit: BoxFit.contain,
                          placeholder: (context, url) {
                            return const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            );
                          },
                          errorWidget: (context, url, error) {
                            return const Center(
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                size: 40,
                                color: AppColors.textSecondary,
                              ),
                            );
                          },
                        ),
                      ),

                      // Discount badge
                      if (product.discountPercentage > 0)
                        Positioned(
                          top: imagePadding,
                          left: imagePadding,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmall ? 6 : 10,
                              vertical: isSmall ? 4 : 7,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Text(
                              '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: isSmall ? 9 : 11,
                              ),
                            ),
                          ),
                        ),

                      // Edit and Delete buttons
                      Positioned(
                        top: imagePadding,
                        right: imagePadding,
                        child: Column(
                          children: [
                            if (onEdit != null)
                              _buildActionButton(
                                icon: Icons.edit_outlined,
                                color: Colors.blue,
                                size: actionSize,
                                onPressed: onEdit!,
                              ),

                            if (onEdit != null && onDelete != null)
                              SizedBox(height: isSmall ? 5 : 8),

                            if (onDelete != null)
                              _buildActionButton(
                                icon: Icons.delete_outline,
                                color: Colors.red,
                                size: actionSize,
                                onPressed: onDelete!,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Product information
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: EdgeInsets.all(contentPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category
                        Text(
                          product.category.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isSmall ? 9 : 11,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: isSmall ? 4 : 8),

                        // Product title
                        Expanded(
                          child: Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),

                        // Rating and price
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: AppColors.rating,
                              size: isSmall ? 15 : 19,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: isSmall ? 10 : 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '\$${product.discountedPrice.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: priceSize,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required double size,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shape: const CircleBorder(),
      child: SizedBox(
        width: size,
        height: size,
        child: IconButton(
          padding: EdgeInsets.zero,
          onPressed: onPressed,
          icon: Icon(
            icon,
            size: size * 0.53,
            color: color,
          ),
        ),
      ),
    );
  }
}
