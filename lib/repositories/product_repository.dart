
import '../models/product_model.dart';
import '../models/product_response_model.dart';
import '../models/product_category_model.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService apiService;

  ProductRepository({required this.apiService});

  // All products

  Future<ProductResponseModel> fetchProducts({
    int limit = 30,
    int skip = 0,
    String? sortBy,
    String? order,
    List<String>? select,
    String? modifiedAfter,
    String? modifiedBefore,
  }) async {
    final response = await apiService.getProducts(
      limit: limit,
      skip: skip,
      sortBy: sortBy,
      order: order,
      select: select,
      modifiedAfter: modifiedAfter,
      modifiedBefore: modifiedBefore,
    );

    return ProductResponseModel.fromJson(response);
  }

  // Single product

  Future<ProductModel> fetchProductDetails(int id) async {
    final response = await apiService.getProductDetails(id);

    return ProductModel.fromJson(response);
  }

  // Search products

  Future<ProductResponseModel> searchProducts(
    String query, {
    int limit = 30,
    int skip = 0,
  }) async {
    final response = await apiService.searchProducts(
      query,
      limit: limit,
      skip: skip,
    );

    return ProductResponseModel.fromJson(response);
  }

  // All categories

  Future<List<ProductCategoryModel>> fetchCategories() async {
    final response = await apiService.getProductCategories();

    if (response is! List) {
      throw Exception('Invalid categories response');
    }

    return response
        .whereType<Map<String, dynamic>>()
        .map(ProductCategoryModel.fromJson)
        .toList();
  }

  // Category slug list

  Future<List<String>> fetchCategoryList() async {
    final response = await apiService.getCategoryList();

    if (response is! List) {
      throw Exception('Invalid category list response');
    }

    return response.map((item) => item.toString()).toList();
  }

  // Products by category

  Future<ProductResponseModel> fetchProductsByCategory(
    String category, {
    int limit = 30,
    int skip = 0,
  }) async {
    final response = await apiService.getProductsByCategory(
      category,
      limit: limit,
      skip: skip,
    );

    return ProductResponseModel.fromJson(response);
  }

  // Add product

  Future<ProductModel> addProduct(
    Map<String, dynamic> body,
  ) async {
    final response = await apiService.addProduct(body);

    return ProductModel.fromJson(response);
  }

  // Update product

  Future<ProductModel> updateProduct(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await apiService.updateProduct(id, body);

    return ProductModel.fromJson(response);
  }

  // Partial update

  Future<ProductModel> patchProduct(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await apiService.patchProduct(id, body);

    return ProductModel.fromJson(response);
  }

  // Delete product

  Future<Map<String, dynamic>> deleteProduct(int id) async {
    final response = await apiService.deleteProduct(id);

    if (response is! Map<String, dynamic>) {
      throw Exception('Invalid delete response');
    }

    return response;
  }
}
