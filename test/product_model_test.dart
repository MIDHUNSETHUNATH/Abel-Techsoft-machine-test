import 'package:flutter_test/flutter_test.dart';

import 'package:abel_techsoft/models/product_model.dart';

void main() {
  group('ProductModel Tests', () {
    final json = {
      'id': 1,
      'title': 'Test Phone',
      'description': 'Test description',
      'category': 'smartphones',
      'price': 100,
      'discountPercentage': 10,
      'rating': 4.5,
      'stock': 20,
      'tags': ['phone', 'electronics'],
      'brand': 'Test Brand',
      'sku': 'TEST123',
      'weight': 2,
      'dimensions': {
        'width': 10,
        'height': 20,
        'depth': 5,
      },
      'warrantyInformation': '1 year warranty',
      'shippingInformation': 'Ships in 2 days',
      'availabilityStatus': 'In Stock',
      'reviews': [
        {
          'rating': 5,
          'comment': 'Excellent product',
          'date': '2024-05-23T08:56:21.618Z',
          'reviewerName': 'John',
          'reviewerEmail': 'john@example.com',
        }
      ],
      'returnPolicy': '30 days return policy',
      'minimumOrderQuantity': 1,
      'meta': {
        'createdAt': '2024-05-23T08:56:21.618Z',
        'updatedAt': '2024-05-23T08:56:21.618Z',
        'barcode': '123456789',
        'qrCode': 'https://example.com/qr.png',
      },
      'thumbnail': 'https://example.com/image.png',
      'images': ['https://example.com/image.png'],
    };

    test('Should parse product JSON correctly', () {
      final product = ProductModel.fromJson(json);

      expect(product.id, 1);
      expect(product.title, 'Test Phone');
      expect(product.brand, 'Test Brand');
      expect(product.price, 100);
      expect(product.rating, 4.5);
      expect(product.reviews.length, 1);
      expect(product.dimensions!.width, 10);
      expect(product.meta!.barcode, '123456789');
    });

    test('Should calculate discounted price correctly', () {
      final product = ProductModel.fromJson(json);

      expect(product.discountedPrice, 90);
    });

    test('Should handle missing optional fields', () {
      final product = ProductModel.fromJson({
        'id': 2,
        'title': 'Simple Product',
      });

      expect(product.title, 'Simple Product');
      expect(product.price, 0);
      expect(product.images, isEmpty);
      expect(product.reviews, isEmpty);
      expect(product.dimensions, isNull);
      expect(product.meta, isNull);
    });
  });
}