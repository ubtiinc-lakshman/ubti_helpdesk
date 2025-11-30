import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl;

  AuthService({required this.baseUrl});

  Future<Map<String, dynamic>> login(String email, String password) async {
    final authRequest = {
      "AuthenticationTypeCode": "FORM",
      "Username": email,
      "Password": password,
    };
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(authRequest),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to login: ${response.body}');
    }
  }

  Future<List<dynamic>> getRoles(String userId) async {
    final response = await http.get(Uri.parse('$baseUrl/roles/$userId'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['roles'] ?? [];
    } else {
      throw Exception('Failed to fetch roles: ${response.body}');
    }
  }
}
