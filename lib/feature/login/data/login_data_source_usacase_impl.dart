import 'dart:convert';

import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decode/jwt_decode.dart';

import '../../../core/storage/local_storage.dart';
import '../../../services/microsoft_auth_service.dart';
import 'login_data_source_usecase.dart';
import 'login_dto.dart';

final String clientId = LocalStorage.prefs.getString("clientId") ?? '';
final String authority = LocalStorage.prefs.getString("authority") ?? '';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;
  final auth = MicrosoftAuthService(
    clientId: clientId,
    authority: authority,
  );

  AuthRemoteDataSourceImpl(this.client);

  final FlutterAppAuth appAuth = FlutterAppAuth();
  final storage = FlutterSecureStorage();

  @override
  Future<UserDataModel?> login(String email, String password) async {
    final response = await client.post(
      Uri.parse("https://example.com/login"),
      body: {'email': email, 'password': password},
    );

    return UserDataModel.fromJson(jsonDecode(response.body));
  }

  @override
  Future<UserDataModel?> loginInViaFabric(String msToken) async {
    // Step 1: Login to Fabric
    //final List<dynamic>? fabricResponse = await loginToDiligenceFabric(msToken);
    final String? fabricResponse = await loginToDiligenceFabric(msToken);

    if (fabricResponse == null) {
      print("Fabric login failed");
      return null;
    }
    // Fabric returns a list → take index 0
    final List<dynamic> result = json.decode(fabricResponse)['Result'];
    final user = result.first;
    final userData = fabricResponse;
    print(user);

    // Save the platform token
    await storage.write(key: "df_token", value: user["Token"]);

    print("Fabric Login Success!");
    print("User Name: ${user["UserName"]}");
    print("Email: ${user["EmailAddress"]}");
    print("UserID: ${user["UserID"]}");
    print("TenantID: ${user["TenantID"]}");
    print("Fabric Token: ${user["Token"]}");
    return UserDataModel.fromJson(jsonDecode(userData));
  }

  Future<String?> loginWithMicrosoft() async {
    String? microsoftToken;
    microsoftToken = await auth.signIn();

    if (microsoftToken == null) return null;

    await storage.write(key: "ms_access_token", value: microsoftToken);
    print("Access Token: $microsoftToken");
    print("Refresh Token stored");
    return microsoftToken;
  }

  Future<String?> loginToDiligenceFabric(String msToken) async {
    final url = Uri.parse(
        "https://ubti-stage-df-api.azurewebsites.net/api/v1/Auth/Login");
    final body = buildDfLoginBody(msToken);

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );
    print(response.toString());
    if (response.statusCode == 200) {
      /// final List<dynamic> result = json.decode(response.body)['Result'];
      return response.body;
    } else {
      print("Fabric Login Failed: ${response.statusCode}");
      print("Response: ${response.body}");
      return null;
    }
  }

  Future<void> fetchProtectedData() async {
    final dfToken = await storage.read(key: "df_token");

    final response = await http.get(
      Uri.parse(
          "https://ubti-stage-df-admin.azurewebsites.net/api/your-endpoint"),
      headers: {
        "Authorization": "Bearer $dfToken",
        "Content-Type": "application/json"
      },
    );

    print(response.body);
  }

  Map<String, dynamic> buildDfLoginBody(String accessToken) {
    return {
      "AccessToken": accessToken,
      "Username": getUserName(accessToken),
      "ExpiryTime": DateTime.now()
          .toUtc()
          .add(const Duration(hours: 1))
          .toIso8601String(),
      "AuthenticationTypeCode": "MS"
    };
  }

  String? getUserName(String token) {
    // Parse JWT payload
    Map<String, dynamic> payload = Jwt.parseJwt(token);
    print("Payload: $payload");
    // Get unique_name
    String? uniqueName = payload['unique_name'];
    print("unique_name: $uniqueName");
    return uniqueName;
  }
}
