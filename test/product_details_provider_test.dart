import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:abel_techsoft/services/api_service.dart';
import 'package:abel_techsoft/repositories/product_repository.dart';
import 'package:abel_techsoft/providers/product_details_provider.dart';

void main() {
  test('Should load selected product details', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/products/1');

      return http.Response(
        jsonEncode({
          'id': 1,
          'title': 'Test Product',
          'description': 'Test description',
          'price': 100,
          'discountPercentage': 10,
          'rating': 4.5,
          'stock': 10,
          'images': [],
        }),
        200,
      );
    });

    final service = ApiService(client: client);

    final provider = ProductDetailsProvider(
      repository: ProductRepository(apiService: service),
    );

    await provider.fetchProduct(1);

    expect(provider.product?.id, 1);
    expect(provider.product?.title, 'Test Product');
    expect(provider.isLoading, false);
    expect(provider.errorMessage, isNull);

    provider.dispose();
    service.dispose();
  });
}