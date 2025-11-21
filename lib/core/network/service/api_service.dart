import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://ubti-stage-df-admin.azurewebsites.net";
  static const String forgotPassword = "/api/v1/Auth/ForgotPassword";
  static const String IsRegistered = "/api/v1/Auth/IsRegistered";
  static const String token = "/common/oauth2/v2.0/token";

  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    final url = Uri.parse("$baseUrl/auth/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Login failed: ${response.body}");
    }
  }
}
