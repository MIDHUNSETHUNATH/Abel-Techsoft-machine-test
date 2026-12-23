import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:abel_techsoft/services/api_service.dart';
import 'package:abel_techsoft/repositories/product_repository.dart';
import 'package:abel_techsoft/providers/product_provider.dart';

void main() {
  group('ProductProvider Tests', () {
    late ApiService service;
    late ProductProvider provider;

    setUp(() {
      final mockClient = MockClient((request) async {
        if (request.url.path == '/products') {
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
        }

        return http.Response('{}', 404);
      });

      service = ApiService(client: mockClient);

      final repository = ProductRepository(
        apiService: service,
      );

      provider = ProductProvider(repository: repository);
    });

    tearDown(() {
      provider.dispose();
      service.dispose();
    });

    test('Should load products successfully', () async {
      await provider.fetchProducts();

      expect(provider.products.length, 1);
      expect(provider.products.first.title, 'Test Product');
      expect(provider.isLoading, false);
      expect(provider.errorMessage, isNull);
    });

    test('Should display error when API fails', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Server Error', 500);
      });

      final failedService = ApiService(client: mockClient);

      final failedProvider = ProductProvider(
        repository: ProductRepository(
          apiService: failedService,
        ),
      );

      await failedProvider.fetchProducts();

      expect(failedProvider.products, isEmpty);
      expect(failedProvider.errorMessage, isNotNull);
      expect(failedProvider.isLoading, false);

      failedProvider.dispose();
      failedService.dispose();
    });
  });
}