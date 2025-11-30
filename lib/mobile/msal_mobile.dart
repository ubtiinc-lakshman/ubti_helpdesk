import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:msal_flutter/msal_flutter.dart';

class MsalMobile {
  final clientId = dotenv.env['CLIENT_ID'] ?? '';
  final authority = dotenv.env['AUTHORITY'] ?? '';
  static final scopes = ["openid", "profile", "email"];

  late final PublicClientApplication pca;
  bool _initialized = false;

  /// Call this before login
  Future<void> init() async {
    if (!_initialized) {
      pca = await PublicClientApplication.createPublicClientApplication(
        clientId,
        authority: authority,
        redirectUri: "msauth.com.example.ubti_helpdesk://auth",
      );
      _initialized = true;
    }
  }

  Future<String?> login() async {
    if (!_initialized) await init(); // ✅ ensure initialization
    try {
      final token = await pca.acquireToken(scopes);
      return token;
    } catch (e) {
      print("MSAL login error: $e");
      return null;
    }
  }

  Future<void> signOut() async {
    if (!_initialized) await init();
    await pca.logout();
  }
}
