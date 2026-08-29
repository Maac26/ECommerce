import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_products.dart';
import '../models/product_model.dart';

// Simule un appel API asynchrone avec délai
final productsProvider = FutureProvider<List<Product>>((ref) async {
  await Future.delayed(const Duration(seconds: 1)); // Simule la latence réseau
  return mockProducts;
});