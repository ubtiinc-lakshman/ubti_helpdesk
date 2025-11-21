import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  final String _base = 'https://api.openai.com/v1';

  String get _apiKey => dotenv.env['OPENAI_API_KEY'] ?? '';

  Future<Map<String, dynamic>> createChatCompletion({
    required List<Map<String, String>> messages,
    String model = 'gpt-5-nano',
  }) async {
    final url = Uri.parse('$_base/chat/completions');
    final body = {
      'model': model,
      'messages': messages,
      'max_tokens': 800,
      'temperature': 0.2,
    };

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.body}');
    }
  }
}
