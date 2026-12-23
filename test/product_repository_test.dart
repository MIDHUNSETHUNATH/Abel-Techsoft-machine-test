import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:abel_techsoft/services/api_service.dart';
import 'package:abel_techsoft/repositories/product_repository.dart';

void main() {
  group('ProductRepository Tests', () {
    test('Should fetch products successfully', () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/products');
        expect(request.url.queryParameters['limit'], '20');

        return http.Response(
          jsonEncode({
            'products': [
              {
                'id': 1,
                'title': 'Test Product',
                'price': 100,
                'rating': 4.5,
                'stock': 10,
              }
            ],
            'total': 1,
            'skip': 0,
            'limit': 20,
          }),
          200,
        );
      });

      final service = ApiService(client: mockClient);
      final repository = ProductRepository(apiService: service);

      final result = await repository.fetchProducts(limit: 20);

      expect(result.products.length, 1);
      expect(result.products.first.title, 'Test Product');
      expect(result.total, 1);

      service.dispose();
    });

    test('Should throw exception for failed API response', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Server Error', 500);
      });

      final service = ApiService(client: mockClient);
      final repository = ProductRepository(apiService: service);

      expect(
        () => repository.fetchProducts(),
        throwsException,
      );

      service.dispose();
    });
  });
}