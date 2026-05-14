import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class SubmitService {
  Future<String?> _getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
  Future<bool> submitTugas(String name, int price, String description, String githubUrl) async {
    final token = await _getToken();
    final url = Uri.parse('${api_config.baseUrl}/api/products/submit'); 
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
    'github_url': githubUrl,
  }),
);
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      } else {
        print('Gagal submit tugas: ${response.body}');
        return false;
      }
    } catch (e) {
      print('error pas submit bjir: $e');
      return false;
    }
  }
}