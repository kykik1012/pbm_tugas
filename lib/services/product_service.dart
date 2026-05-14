import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/product_model.dart';

class ProductService {
  
  Future<String?> _getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  
  Future<List<product_model>> getProducts() async {
    final token = await _getToken();
    final url = Uri.parse('${api_config.baseUrl}/api/products');

    try {
      final response = await http.get(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token', 
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List<dynamic> productsJson = data['data']['products'];
        
        
        return productsJson.map((json) => product_model.fromJson(json)).toList();
      } else {
        print('Gagal mengambil daftar produk: ${response.body}');
        return [];
      }
    } catch (e) {
      print('Terjadi error saat mengambil produk: $e');
      return [];
    }
  }

  
  Future<bool> createProduct(String name, int price, String description) async {
    final token = await _getToken();
    final url = Uri.parse('${api_config.baseUrl}/api/products');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'name': name,
          'price': price,
          'description': description,
        }),
      );

      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return true; 
      } else {
        print('Gagal menyimpan draft produk: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Terjadi error saat menyimpan draft: $e');
      return false;
    }
  }

  Future<bool> deleteProduct(int id) async {
    final token = await _getToken();
    final url = Uri.parse('${api_config.baseUrl}/api/products/$id');

    try {
      final response = await http.delete(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token', 
        },
      );
      
      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else {
        print('Gagal menghapus produk: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Terjadi error saat menghapus: $e');
      return false;
    }
  }
}