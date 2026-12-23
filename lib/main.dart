import 'package:abel_techsoft/routes/app_pages.dart';
import 'package:abel_techsoft/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/product_provider.dart';
import 'repositories/product_repository.dart';
import 'services/api_service.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final apiService = ApiService();

  final repository = ProductRepository(
    apiService: apiService,
  );

  runApp(
    MultiProvider(
      providers: [
        Provider<ProductRepository>.value(
          value: repository,
        ),

        ChangeNotifierProvider<ProductProvider>(
          create: (context) => ProductProvider(
            repository: context.read<ProductRepository>(),
          )
            ..fetchProducts()
            ..fetchCategories(),
        ),
      ],
      child: const ProductExplorerApp(),
    ),
  );
}

class ProductExplorerApp extends StatelessWidget {
  const ProductExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Explorer',
      theme: AppTheme.lightTheme,
       initialRoute: AppRoutes.splash,
      routes: AppPages.routes,
    );
  }
}