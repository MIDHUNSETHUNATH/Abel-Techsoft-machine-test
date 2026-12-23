import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_details_provider.dart';
import '../repositories/product_repository.dart';
import '../widgets/app_loading.dart';
import '../widgets/app_error.dart';
import '../widgets/product_image_gallery.dart';
import '../core/constants/app_colors.dart';

class ProductDetailsScreen extends StatelessWidget {
  final int productId;
  final ProductRepository repository;

  const ProductDetailsScreen({
    super.key,
    required this.productId,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductDetailsProvider(
        repository: repository,
      )..fetchProduct(productId),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Product Details'),
        ),
        body: Consumer<ProductDetailsProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const AppLoading();
            }

            if (provider.errorMessage != null) {
              return AppError(
                message: provider.errorMessage!,
                onRetry: () => provider.fetchProduct(productId),
              );
            }

            final product = provider.product;

            if (product == null) {
              return const Center(
                child: Text('Product not found'),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductImageGallery(
                    images: product.images.isNotEmpty
                        ? product.images
                        : [product.thumbnail],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    product.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: AppColors.rating,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        product.rating.toStringAsFixed(2),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                        style: const TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Text(
                    '\$${product.discountedPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 27,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),

                  const SizedBox(height: 22),

                  _sectionTitle('Description'),
                  Text(product.description),

                  const SizedBox(height: 22),

                  _sectionTitle('Product Information'),

                  _info('Brand', product.brand),
                  _info('SKU', product.sku),
                  _info('Stock', '${product.stock}'),
                  _info('Weight', '${product.weight}'),
                  _info('Availability', product.availabilityStatus),
                  _info('Warranty', product.warrantyInformation),
                  _info('Shipping', product.shippingInformation),
                  _info('Return policy', product.returnPolicy),
                  _info(
                    'Minimum order',
                    '${product.minimumOrderQuantity}',
                  ),

                  if (product.dimensions != null) ...[
                    const SizedBox(height: 22),
                    _sectionTitle('Dimensions'),
                    _info('Width', '${product.dimensions!.width}'),
                    _info('Height', '${product.dimensions!.height}'),
                    _info('Depth', '${product.dimensions!.depth}'),
                  ],

                  if (product.tags.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    _sectionTitle('Tags'),
                    Wrap(
                      spacing: 8,
                      children: product.tags
                          .map((tag) => Chip(label: Text(tag)))
                          .toList(),
                    ),
                  ],

                  if (product.reviews.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    _sectionTitle('Customer Reviews'),

                    ...product.reviews.map(
                      (review) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                review.reviewerName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 17,
                                    color: AppColors.rating,
                                  ),
                                  Text('${review.rating}/5'),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(review.comment),
                              if (review.date != null)
                                Text(
                                  review.date!
                                      .toLocal()
                                      .toString()
                                      .split(' ')
                                      .first,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],

                  if (product.meta != null) ...[
                    const SizedBox(height: 22),
                    _sectionTitle('Additional Information'),
                    _info('Barcode', product.meta!.barcode),
                    _info(
                      'Created',
                      product.meta!.createdAt?.toString() ?? '',
                    ),
                    _info(
                      'Updated',
                      product.meta!.updatedAt?.toString() ?? '',
                    ),
                    _info('QR Code', product.meta!.qrCode),
                  ],

                  const SizedBox(height: 30),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value.isEmpty ? 'Not available' : value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}