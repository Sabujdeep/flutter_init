import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String _baseUrl = "https://dummyjson.com";

  Future<Map<String, dynamic>> login(String username, String password) async {
    final url = Uri.parse("$_baseUrl/auth/login");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "username": username,
        "password": password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      // success
      return {
        "success": true,
        "data": data, // contains token + user info
      };
    } else {
      // failed
      return {
        "success": false,
        "message": data["message"] ?? "Login failed",
      };
    }
  }
}
