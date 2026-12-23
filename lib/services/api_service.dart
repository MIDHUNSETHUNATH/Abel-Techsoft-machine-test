import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/config/app_config.dart';
import '../core/constants/api_endpoints.dart';

class ApiService {
  final http.Client client;

  ApiService({http.Client? client})
      : client = client ?? http.Client();

  Uri _buildUri(
    String endpoint, {
    Map<String, String>? queryParameters,
  }) {
    return Uri.parse(
      '${AppConfig.baseUrl}$endpoint',
    ).replace(queryParameters: queryParameters);
  }

  Future<dynamic> _request(
    String method,
    String endpoint, {
    Map<String, String>? queryParameters,
    Map<String, dynamic>? body,
  }) async {
    final uri = _buildUri(
      endpoint,
      queryParameters: queryParameters,
    );

    final headers = {
      'Content-Type': 'application/json',
    };

    late http.Response response;

    try {
      switch (method) {
        case 'GET':
          response = await client.get(uri, headers: headers)
              .timeout(AppConfig.connectionTimeout);
          break;

        case 'POST':
          response = await client.post(
            uri,
            headers: headers,
            body: jsonEncode(body),
          ).timeout(AppConfig.connectionTimeout);
          break;

        case 'PUT':
          response = await client.put(
            uri,
            headers: headers,
            body: jsonEncode(body),
          ).timeout(AppConfig.connectionTimeout);
          break;

        case 'PATCH':
          response = await client.patch(
            uri,
            headers: headers,
            body: jsonEncode(body),
          ).timeout(AppConfig.connectionTimeout);
          break;

        case 'DELETE':
          response = await client.delete(uri, headers: headers)
              .timeout(AppConfig.connectionTimeout);
          break;

        default:
          throw Exception('Unsupported HTTP method');
      }
    } on http.ClientException {
      rethrow;
    }

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      if (response.body.isEmpty) return null;

      return jsonDecode(response.body);
    }

    throw Exception(
      'Request failed with status ${response.statusCode}',
    );
  }

  // GET: All products

  Future<dynamic> getProducts({
    int limit = 30,
    int skip = 0,
    String? sortBy,
    String? order,
    List<String>? select,
    String? modifiedAfter,
    String? modifiedBefore,
  }) {
    return _request(
      'GET',
      ApiEndpoints.products,
      queryParameters: {
        'limit': limit.toString(),
        'skip': skip.toString(),
        if (sortBy != null) 'sortBy': sortBy,
        if (order != null) 'order': order,
        if (select != null && select.isNotEmpty)
          'select': select.join(','),
        if (modifiedAfter != null) 'modifiedAfter': modifiedAfter,
        if (modifiedBefore != null) 'modifiedBefore': modifiedBefore,
      },
    );
  }

  // GET: Single product

  Future<dynamic> getProductDetails(int id) {
    return _request(
      'GET',
      ApiEndpoints.productDetails(id),
    );
  }

  // GET: Search products

  Future<dynamic> searchProducts(String query, {
    int limit = 30,
    int skip = 0,
  }) {
    return _request(
      'GET',
      ApiEndpoints.searchProducts,
      queryParameters: {
        'q': query,
        'limit': limit.toString(),
        'skip': skip.toString(),
      },
    );
  }

  // GET: Categories with name, slug and URL

  Future<dynamic> getProductCategories() {
    return _request('GET', ApiEndpoints.productCategories);
  }

  // GET: Category slug list

  Future<dynamic> getCategoryList() {
    return _request('GET', ApiEndpoints.categoryList);
  }

  // GET: Products by category

  Future<dynamic> getProductsByCategory(
    String category, {
    int limit = 30,
    int skip = 0,
  }) {
    return _request(
      'GET',
      '${ApiEndpoints.category}/$category',
      queryParameters: {
        'limit': limit.toString(),
        'skip': skip.toString(),
      },
    );
  }

  // POST: Add product

  Future<dynamic> addProduct(Map<String, dynamic> body) {
    return _request(
      'POST',
      ApiEndpoints.addProduct,
      body: body,
    );
  }

  // PUT: Replace product data

  Future<dynamic> updateProduct(
    int id,
    Map<String, dynamic> body,
  ) {
    return _request(
      'PUT',
      ApiEndpoints.productDetails(id),
      body: body,
    );
  }

  // PATCH: Update selected product fields

  Future<dynamic> patchProduct(
    int id,
    Map<String, dynamic> body,
  ) {
    return _request(
      'PATCH',
      ApiEndpoints.productDetails(id),
      body: body,
    );
  }

  // DELETE: Delete product

  Future<dynamic> deleteProduct(int id) {
    return _request(
      'DELETE',
      ApiEndpoints.productDetails(id),
    );
  }

  void dispose() {
    client.close();
  }
}