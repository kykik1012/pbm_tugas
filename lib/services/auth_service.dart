import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../config/api_config.dart'; 

class AuthService {
  Future<user_model?> login(String nim, String password) async {
    final url = Uri.parse('${api_config.baseUrl}/api/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'username': nim,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String token = data['data']['token'];
        
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        print('Cihuy token berhasil disimpan: $token');

        Map<String, dynamic> userData = data['data']['user'];
        return user_model.fromJson(userData);
      } else {
        print('Login gagal bjir: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Terjadi error pada koneksi: $e');
      return null;
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token'); 
    print('Token berhasil dihapus.');
  }
}