
import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../models/product_category_model.dart';
import '../models/product_response_model.dart';
import '../repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository;

  ProductProvider({required this.repository});

  // Listing state

  List<ProductModel> _products = [];
  List<ProductModel> get products => List.unmodifiable(_products);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  int _total = 0;
  int get total => _total;

  int _skip = 0;
  int get skip => _skip;

  final int _limit = 20;

  bool get hasMore => _products.length < _total;

  // Category state

  List<ProductCategoryModel> _categories = [];
  List<ProductCategoryModel> get categories =>
      List.unmodifiable(_categories);

  List<String> _categorySlugs = [];
  List<String> get categorySlugs =>
      List.unmodifiable(_categorySlugs);

  bool _isCategoriesLoading = false;
  bool get isCategoriesLoading => _isCategoriesLoading;

  String? _categoryError;
  String? get categoryError => _categoryError;

  String? _selectedCategory;
  String? get selectedCategory => _selectedCategory;

  // Search state

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // Sorting state

  String? _sortBy;
  String? _order;

  // Date filtering state

  String? _modifiedAfter;
  String? _modifiedBefore;

  // CRUD operation state

  bool _isOperationLoading = false;
  bool get isOperationLoading => _isOperationLoading;

  String? _operationError;
  String? get operationError => _operationError;

  // Request tracking prevents stale responses overwriting new results.

  int _requestId = 0;

  // 1. Fetch products

  Future<void> fetchProducts({bool refresh = false}) async {
    if (_isLoadingMore) return;

    final requestId = ++_requestId;

    if (refresh) {
      _skip = 0;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _getProductsPage(_skip);

      if (requestId != _requestId) return;

      _products = response.products;
      _total = response.total;
      _skip = response.skip + response.products.length;
    } catch (e) {
      if (requestId == _requestId) {
        _errorMessage = 'Unable to load products. Please try again.';
      }
    } finally {
      if (requestId == _requestId) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  // 2. Common pagination endpoint selection

  Future<ProductResponseModel> _getProductsPage(int skip) {
    if (_searchQuery.isNotEmpty) {
      return repository.searchProducts(
        _searchQuery,
        limit: _limit,
        skip: skip,
      );
    }

    if (_selectedCategory != null) {
      return repository.fetchProductsByCategory(
        _selectedCategory!,
        limit: _limit,
        skip: skip,
      );
    }

    return repository.fetchProducts(
      limit: _limit,
      skip: skip,
      sortBy: _sortBy,
      order: _order,
      modifiedAfter: _modifiedAfter,
      modifiedBefore: _modifiedBefore,
    );
  }

  // 3. Load more products

  Future<void> loadMoreProducts() async {
    if (_isLoading ||
        _isLoadingMore ||
        !hasMore) {
      return;
    }

    final requestId = _requestId;

    _isLoadingMore = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _getProductsPage(_skip);

      if (requestId != _requestId) return;

      final existingIds = _products.map((p) => p.id).toSet();

      _products.addAll(
        response.products.where(
          (product) => !existingIds.contains(product.id),
        ),
      );

      _total = response.total;
      _skip = response.skip + response.products.length;
    } catch (e) {
      if (requestId == _requestId) {
        _errorMessage = 'Unable to load more products.';
      }
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  // 4. Search products

  Future<void> searchProducts(String query) async {
    _searchQuery = query.trim();

    _selectedCategory = null;
    _sortBy = null;
    _order = null;
    _modifiedAfter = null;
    _modifiedBefore = null;

    await fetchProducts(refresh: true);
  }

  // 5. Fetch categories

  Future<void> fetchCategories() async {
    if (_isCategoriesLoading) return;

    _isCategoriesLoading = true;
    _categoryError = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        repository.fetchCategories(),
        repository.fetchCategoryList(),
      ]);

      _categories = results[0] as List<ProductCategoryModel>;
      _categorySlugs = results[1] as List<String>;
    } catch (e) {
      _categoryError = 'Unable to load categories.';
    } finally {
      _isCategoriesLoading = false;
      notifyListeners();
    }
  }

  // 6. Filter by category

  Future<void> filterByCategory(String? category) async {
    _selectedCategory = category;

    _searchQuery = '';
    _sortBy = null;
    _order = null;
    _modifiedAfter = null;
    _modifiedBefore = null;

    await fetchProducts(refresh: true);
  }

  // 7. Sort products

  Future<void> sortProducts({
    required String sortBy,
    required String order,
  }) async {
    _sortBy = sortBy;
    _order = order;

    _searchQuery = '';
    _selectedCategory = null;
    _modifiedAfter = null;
    _modifiedBefore = null;

    await fetchProducts(refresh: true);
  }

  // 8. Filter by modified date

  Future<void> filterByModifiedDate({
    String? modifiedAfter,
    String? modifiedBefore,
  }) async {
    _modifiedAfter = modifiedAfter;
    _modifiedBefore = modifiedBefore;

    _searchQuery = '';
    _selectedCategory = null;
    _sortBy = null;
    _order = null;

    await fetchProducts(refresh: true);
  }

  // 9. Add product
// Add product
Future<ProductModel?> addProduct(
  Map<String, dynamic> body,
) async {
  final product = await _performOperation(
    () => repository.addProduct(body),
  );

  if (product != null) {
    _products.insert(0, product);
    _total++;
    notifyListeners();
  }

  return product;
}

// Update product
Future<ProductModel?> updateProduct(
  int id,
  Map<String, dynamic> body,
) async {
  final updatedProduct = await _performOperation(
    () => repository.updateProduct(id, body),
  );

  if (updatedProduct != null) {
    _updateLocalProduct(id, body);
  }

  return updatedProduct;
}

// Partial update
Future<ProductModel?> patchProduct(
  int id,
  Map<String, dynamic> body,
) async {
  final updatedProduct = await _performOperation(
    () => repository.patchProduct(id, body),
  );

  if (updatedProduct != null) {
    _updateLocalProduct(id, body);
  }

  return updatedProduct;
}

// Update local product without losing existing fields
void _updateLocalProduct(
  int id,
  Map<String, dynamic> body,
) {
  final index = _products.indexWhere(
    (product) => product.id == id,
  );

  if (index == -1) return;

  final oldProduct = _products[index];

  _products[index] = oldProduct.copyWith(
    title: body['title'] as String?,
    description: body['description'] as String?,
    category: body['category'] as String?,
    price: (body['price'] as num?)?.toDouble(),
    stock: (body['stock'] as num?)?.toInt(),
    brand: body['brand'] as String?,
    thumbnail: body['thumbnail'] as String?,
  );

  notifyListeners();
}
  // 12. Delete product

  Future<Map<String, dynamic>?> deleteProduct(int id) async {
    _isOperationLoading = true;
    _operationError = null;
    notifyListeners();

    try {
      final result = await repository.deleteProduct(id);

      if (result['isDeleted'] == true) {
        _products.removeWhere((product) => product.id == id);

        if (_total > 0) {
          _total--;
        }
      }

      return result;
    } catch (e) {
      _operationError = 'Unable to delete product.';
      return null;
    } finally {
      _isOperationLoading = false;
      notifyListeners();
    }
  }

  // Common CRUD operation handler

  Future<ProductModel?> _performOperation(
    Future<ProductModel> Function() operation,
  ) async {
    _isOperationLoading = true;
    _operationError = null;
    notifyListeners();

    try {
      return await operation();
    } catch (e) {
      _operationError = 'Operation failed. Please try again.';
      return null;
    } finally {
      _isOperationLoading = false;
      notifyListeners();
    }
  }

  // 13. Clear filters

  Future<void> clearFilters() async {
    _searchQuery = '';
    _selectedCategory = null;
    _sortBy = null;
    _order = null;
    _modifiedAfter = null;
    _modifiedBefore = null;

    await fetchProducts(refresh: true);
  }
}
