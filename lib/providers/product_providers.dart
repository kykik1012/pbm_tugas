import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  List<product_model> _products = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<product_model> get products => _products;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); 

    try {
      _products = await _productService.getProducts();
    } catch (e) {
      _errorMessage = 'Gagal memuat data produk.';
    } finally {
      _isLoading = false;
      notifyListeners(); 
    }
  }

  Future<bool> addDraft(String name, int price, String description) async {
    _isLoading = true;
    notifyListeners();

    bool success = await _productService.createProduct(name, price, description);

    if (success) {
      await fetchProducts(); 
      return true;
    } else {
      _isLoading = false;
      _errorMessage = 'Gagal menyimpan draft produk.';
      notifyListeners();
      return false;
    }
  }

  Future<void> deleteProduct(int productId) async {
    bool success = await _productService.deleteProduct(productId);
    if (success) {
      _products.removeWhere((product) => product.id == productId);
      notifyListeners(); 
    } else {
      _errorMessage = 'Gagal menghapus produk dari server.';
      notifyListeners();
    }
  }
}