import 'package:abel_techsoft/models/product_create_model.dart';

import 'product_dimensions_model.dart';
import 'product_review_model.dart';


class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;

  final double price;
  final double discountPercentage;
  final double rating;

  final int stock;
  final List<String> tags;

  final String brand;
  final String sku;
  final double weight;

  final ProductDimensionsModel? dimensions;

  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;

  final List<ProductReviewModel> reviews;

  final String returnPolicy;
  final int minimumOrderQuantity;

  final ProductMetaModel? meta;

  final String thumbnail;
  final List<String> images;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',

      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,

      stock: (json['stock'] as num?)?.toInt() ?? 0,

      tags: (json['tags'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),

      brand: json['brand']?.toString() ?? '',
      sku: json['sku']?.toString() ?? '',
      weight: (json['weight'] as num?)?.toDouble() ?? 0,

      dimensions: json['dimensions'] is Map<String, dynamic>
          ? ProductDimensionsModel.fromJson(
              json['dimensions'] as Map<String, dynamic>,
            )
          : null,

      warrantyInformation:
          json['warrantyInformation']?.toString() ?? '',

      shippingInformation:
          json['shippingInformation']?.toString() ?? '',

      availabilityStatus:
          json['availabilityStatus']?.toString() ?? '',

      reviews: (json['reviews'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(ProductReviewModel.fromJson)
          .toList(),

      returnPolicy: json['returnPolicy']?.toString() ?? '',

      minimumOrderQuantity:
          (json['minimumOrderQuantity'] as num?)?.toInt() ?? 0,

      meta: json['meta'] is Map<String, dynamic>
          ? ProductMetaModel.fromJson(
              json['meta'] as Map<String, dynamic>,
            )
          : null,

      thumbnail: json['thumbnail']?.toString() ?? '',

      images: (json['images'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  double get discountedPrice =>
      price * (1 - discountPercentage / 100);
       // Copy existing product and update selected fields
  ProductModel copyWith({
    String? title,
    String? description,
    String? category,
    double? price,
    int? stock,
    String? brand,
    String? thumbnail,
  }) {
    return ProductModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      discountPercentage: discountPercentage,
      rating: rating,
      stock: stock ?? this.stock,
      tags: tags,
      brand: brand ?? this.brand,
      sku: sku,
      weight: weight,
      dimensions: dimensions,
      warrantyInformation: warrantyInformation,
      shippingInformation: shippingInformation,
      availabilityStatus: availabilityStatus,
      reviews: reviews,
      returnPolicy: returnPolicy,
      minimumOrderQuantity: minimumOrderQuantity,
      meta: meta,
      thumbnail: thumbnail ?? this.thumbnail,
      images: images,
    );
  }
}
