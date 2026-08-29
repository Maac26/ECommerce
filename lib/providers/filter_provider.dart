import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import 'products_provider.dart';

enum SortOption { priceAsc, priceDesc, name }

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedCategoryProvider = StateProvider<String>((ref) => 'Tous');
final sortOptionProvider = StateProvider<SortOption>((ref) => SortOption.name);

// Provider combiné calculant les produits filtrés
final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final category = ref.watch(selectedCategoryProvider);
  final sort = ref.watch(sortOptionProvider);

  return productsAsync.whenData((products) {
    var list = products.where((p) {
      final matchesQuery = p.title.toLowerCase().contains(query);
      final matchesCategory = category == 'Tous' || p.category == category;
      return matchesQuery && matchesCategory;
    }).toList();

    switch (sort) {
      case SortOption.priceAsc:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceDesc:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.name:
        list.sort((a, b) => a.title.compareTo(b.title));
        break;
    }
    return list;
  });
});