class ProductDimensionsModel {
  final double width;
  final double height;
  final double depth;

  const ProductDimensionsModel({
    required this.width,
    required this.height,
    required this.depth,
  });

  factory ProductDimensionsModel.fromJson(Map<String, dynamic> json) {
    return ProductDimensionsModel(
      width: (json['width'] as num?)?.toDouble() ?? 0,
      height: (json['height'] as num?)?.toDouble() ?? 0,
      depth: (json['depth'] as num?)?.toDouble() ?? 0,
    );
  }
}