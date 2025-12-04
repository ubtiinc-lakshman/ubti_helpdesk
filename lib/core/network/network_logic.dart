import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/project_config_model.dart';

final String _apiKey =
    "71HMEJbc4sd8YXRRDXd4dE4YP0Y0ue3BwDBFs9Z5lfFPWnQRNiieSdC1F1wIRaew";

class NetworkLogic {
  http.Response? _cachedResponse;

  Future<AppProjectResponse?> fetchProjectConfigAPI() async {
    try {
      // Fetch only once
      _cachedResponse ??= await http.get(
        Uri.parse("https://ubtiinc-point.hasura.app/api/rest/project/10202"),
        headers: {
          "x-hasura-admin-secret": _apiKey,
          "content-type": "application/json",
        },
      );

      final res = _cachedResponse!;
      print("fetchProjectConfigAPI: ${res.body}");

      if (res.statusCode == 200) {
        return AppProjectResponse.fromJson(jsonDecode(res.body));
      }
    } catch (e) {
      print("fetchProjectConfigAPI Error: $e");
    }

    return null;
  }
}

