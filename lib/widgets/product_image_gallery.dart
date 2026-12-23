import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../core/constants/app_colors.dart';

class ProductImageGallery extends StatelessWidget {
  final List<String> images;

  const ProductImageGallery({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    final validImages = images.where((e) => e.isNotEmpty).toList();

    if (validImages.isEmpty) {
      return const SizedBox(
        height: 280,
        child: Center(
          child: Icon(Icons.image_not_supported, size: 60),
        ),
      );
    }

    return SizedBox(
      height: 300,
      child: PageView.builder(
        itemCount: validImages.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: CachedNetworkImage(
              imageUrl: validImages[index],
              fit: BoxFit.contain,
              placeholder: (context, url) =>
                  const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(
                Icons.broken_image_outlined,
                size: 50,
              ),
            ),
          );
        },
      ),
    );
  }
}