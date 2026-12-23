class ApiEndpoints {
  ApiEndpoints._();

  static const String products = '/products';
  static const String searchProducts = '/products/search';
  static const String productCategories = '/products/categories';
  static const String categoryList = '/products/category-list';
  static const String category = '/products/category';
  static const String addProduct = '/products/add';

  static String productDetails(int id) => '/products/$id';
}