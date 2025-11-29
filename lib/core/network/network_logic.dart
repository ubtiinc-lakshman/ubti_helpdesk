import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../model/project_config_model.dart';

final String _apiKey = dotenv.env['API_KEY'] ?? '';

class NetworkLogic {
  Future<AppProjectResponse?> fetchProjectConfigAPI() async {
    try {
      final response = await http.get(
        Uri.parse("https://ubtiinc-point.hasura.app/api/rest/project/10202"),
        headers: {
          "x-hasura-admin-secret": _apiKey,
          "content-type": "application/json",
        },
      );
      print("fetchProjectConfigAPI: ${response.body.toString()}");
      if (response.statusCode == 200) {
        final data = AppProjectResponse.fromJson(jsonDecode(response.body));
        return data;
      }
    } catch (e) {
      print("Token fetch error: $e");
    }

    return null;
  }
}
