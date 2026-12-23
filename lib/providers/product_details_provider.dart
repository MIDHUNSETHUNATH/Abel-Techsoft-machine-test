import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductDetailsProvider extends ChangeNotifier {
  final ProductRepository repository;

  ProductDetailsProvider({
    required this.repository,
  });

  ProductModel? _product;
  ProductModel? get product => _product;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProduct(int id) async {
    _isLoading = true;
    _errorMessage = null;
    _product = null;
    notifyListeners();

    try {
      _product = await repository.fetchProductDetails(id);
    } catch (e) {
      _errorMessage = 'Unable to load product details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}