class ProductReviewModel {
  final int rating;
  final String comment;
  final DateTime? date;
  final String reviewerName;
  final String reviewerEmail;

  const ProductReviewModel({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory ProductReviewModel.fromJson(Map<String, dynamic> json) {
    return ProductReviewModel(
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
      date: DateTime.tryParse(json['date']?.toString() ?? ''),
      reviewerName: json['reviewerName']?.toString() ?? '',
      reviewerEmail: json['reviewerEmail']?.toString() ?? '',
    );
  }
}