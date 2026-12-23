
import 'package:abel_techsoft/screens/roduct_form_screen.dart';
import 'package:abel_techsoft/utils/product_delete_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/category_filter.dart';
import '../widgets/product_sort_menu.dart';
import '../widgets/app_loading.dart';
import '../widgets/app_error.dart';
import '../widgets/app_empty.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Discover Products'),
  actions: [
    // Add Product
    IconButton(
      tooltip: 'Add Product',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ProductFormScreen(),
          ),
        );
      },
      icon: const Icon(Icons.add_circle_outline),
    ),

    // Sort Products
    ProductSortMenu(
      onSelected: (value) {
        final parts = value.split('_');

        context.read<ProductProvider>().sortProducts(
              sortBy: parts[0],
              order: parts[1],
            );
      },
    ),

    // Refresh Products
    IconButton(
      tooltip: 'Refresh',
      onPressed: () {
        context.read<ProductProvider>().fetchProducts(
              refresh: true,
            );
      },
      icon: const Icon(Icons.refresh),
    ),
  ],
),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.products.isEmpty) {
            return const AppLoading();
          }

          if (provider.errorMessage != null &&
              provider.products.isEmpty) {
            return AppError(
              message: provider.errorMessage!,
              onRetry: () {
                provider.fetchProducts(refresh: true);
              },
            );
          }

          if (provider.products.isEmpty) {
            return AppEmpty(
              message: 'No products found',
              onReset: provider.clearFilters,
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchProducts(refresh: true),
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is ScrollUpdateNotification ||
                    notification is OverscrollNotification) {
                  final metrics = notification.metrics;

                  // Load next page when 300 pixels
                  // remain before reaching the bottom.
                  if (metrics.pixels >=
                      metrics.maxScrollExtent - 300) {
                    if (!provider.isLoadingMore &&
                        !provider.isLoading &&
                        provider.hasMore) {
                      provider.loadMoreProducts();
                    }
                  }
                }

                return false;
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        16, 8, 16, 18,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Explore our collection',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 16),

                          ProductSearchBar(
                            onChanged: provider.searchProducts,
                            onClear: provider.clearFilters,
                          ),

                          const SizedBox(height: 16),

                          if (provider.categories.isNotEmpty)
                            CategoryFilter(
                              categories: provider.categories,
                              selectedCategory:
                                  provider.selectedCategory,
                              onSelected:
                                  provider.filterByCategory,
                            ),
                        ],
                      ),
                    ),
                  ),

                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final product =
                              provider.products[index];

                         
                          return ProductCard(
  product: product,

  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          productId: product.id,
          repository: provider.repository,
        ),
      ),
    );
  },

  onEdit: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(
          product: product,
        ),
      ),
    );
  },

  onDelete: () {
    confirmDelete(context, provider, product);
  },
);
                        },
                        childCount: provider.products.length,
                      ),
                      gridDelegate:
                       SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 260,
  crossAxisSpacing: 14,
  mainAxisSpacing: 14,
  childAspectRatio: 0.80,
),
                    ),
                  ),

                  // Pagination loading indicator
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: provider.isLoadingMore
                            ? const CircularProgressIndicator()
                            : provider.errorMessage != null
                                ? TextButton(
                                    onPressed:
                                        provider.loadMoreProducts,
                                    child: const Text(
                                      'Retry loading products',
                                    ),
                                  )
                                : provider.hasMore
                                    ? const SizedBox(height: 20)
                                    : const Text(
                                        'You have reached the end',
                                      ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
