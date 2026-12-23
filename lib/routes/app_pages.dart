import 'package:flutter/material.dart';

import '../screens/splash_screen.dart';
import '../screens/product_list_screen.dart';
import 'app_routes.dart';

class AppPages {
  static Map<String, WidgetBuilder> get routes => {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.home: (context) => const ProductListScreen(),
      };
}