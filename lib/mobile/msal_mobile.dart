import 'package:msal_flutter/msal_flutter.dart';

class MsalMobile {
  final String clientId;
  final String authority;

  MsalMobile({
    required this.clientId,
    required this.authority,
  });

  static final scopes = ["openid", "profile", "email"];

  late final PublicClientApplication pca;
  bool _initialized = false;

  /// Call this before login
  Future<void> init() async {
    if (!_initialized) {
      pca = await PublicClientApplication.createPublicClientApplication(
        clientId,
        authority: authority,
        redirectUri:
            "msauth://com.example.ubti_helpdesk/lvGC0B4SWYU8tNPHg%2FbdMjQinZQ%3D",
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
