class ProductCategoryModel {
  final String slug;
  final String name;
  final String url;

  const ProductCategoryModel({
    required this.slug,
    required this.name,
    required this.url,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      slug: json['slug']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}