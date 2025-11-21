import 'dart:convert';

import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decode/jwt_decode.dart';

import '../../../services/microsoft_auth_service.dart';

final FlutterAppAuth appAuth = FlutterAppAuth();
final storage = FlutterSecureStorage();
const String clientId = "d5a4b118-30d4-4267-9dcf-155588932b05";
const String tenantId = "common/oauth2";

// Microsoft endpoints
const String issuer = "https://login.microsoftonline.com/$tenantId/v2.0";

const String redirectUri =
    "https://ubti-stage-df-admin.azurewebsites.net/auth/login";

const List<String> scopes = [
  "openid",
  "email",
  "profile",
  "offline_access",
  "https://graph.microsoft.com/User.Read",
  // Add Fabric/PowerBI scopes if required
  // "https://analysis.windows.net/powerbi/api/.default"
];

Future<String?> loginWithMicrosoft() async {
  print(clientId);
  print(redirectUri);
  String? microsoftToken;
  final auth = MicrosoftAuthService();
  final request = AuthorizationTokenRequest(
    clientId,
    redirectUri,
    serviceConfiguration: const AuthorizationServiceConfiguration(
      authorizationEndpoint: "$issuer/oauth2/v2.0/authorize",
      tokenEndpoint: "$issuer/oauth2/v2.0/token",
    ),
    scopes: scopes,
  );
  microsoftToken = await auth.signIn();
  //final result = await appAuth.authorizeAndExchangeCode(request);

  if (microsoftToken == null) return null;

  await storage.write(key: "ms_access_token", value: microsoftToken);
  print("Access Token: ${microsoftToken}");
  print("Refresh Token stored");
  return microsoftToken;
}

Future<List<dynamic>?> loginToDiligenceFabric(String msToken) async {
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
    final List<dynamic> result = json.decode(response.body)['Result'];
    return result;
  } else {
    print("Fabric Login Failed: ${response.statusCode}");
    print("Response: ${response.body}");
    return null;
  }
}

Future<void> signInToFabric() async {
  // Step 1: Microsoft Login
  final msToken = await loginWithMicrosoft();
  if (msToken == null) {
    print("Microsoft login failed");
    return;
  }

  // Step 2: Login to Fabric
  final List<dynamic>? fabricResponse = await loginToDiligenceFabric(msToken);

  if (fabricResponse == null) {
    print("Fabric login failed");
    return;
  }
  // Fabric returns a list → take index 0
  final user = fabricResponse.first;
  print(user);

  // Save the platform token
  await storage.write(key: "df_token", value: user["Token"]);

  print("Fabric Login Success!");
  print("User Name: ${user["UserName"]}");
  print("Email: ${user["EmailAddress"]}");
  print("UserID: ${user["UserID"]}");
  print("TenantID: ${user["TenantID"]}");
  print("Fabric Token: ${user["Token"]}");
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
    "ExpiryTime":
        DateTime.now().toUtc().add(const Duration(hours: 1)).toIso8601String(),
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
