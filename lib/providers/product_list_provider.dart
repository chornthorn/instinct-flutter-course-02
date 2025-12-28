import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/products_service.dart';

class ProductListProvider extends ChangeNotifier {
  final ProductsService _productsService;

  ProductListProvider({required ProductsService productsService})
    : _productsService = productsService;

  List<ProductResModel> _products = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<ProductResModel> get products => _products;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _productsService.getProducts();
    } catch (error) {
      _errorMessage = error.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
