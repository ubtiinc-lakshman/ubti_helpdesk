import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:msal_flutter/msal_flutter.dart';

class MsalMobile {
  final clientId = dotenv.env['CLIENT_ID'] ?? '';
  final authority = dotenv.env['AUTHORITY'] ?? '';
  static final scopes = ["openid", "profile", "email"];

  late final PublicClientApplication pca;

  Future<void> init() async {
    pca = await PublicClientApplication.createPublicClientApplication(
      clientId,
      authority: authority,
      redirectUri: "msauth.com.example.ubti_helpdesk://auth",
    );
  }

  Future<String?> login() async {
    try {
      // acquireToken takes ONLY a List<String>
      final token = await pca.acquireToken(["openid", "email", "profile"]);

      // It returns a String, so you return it directly
      return token;
    } catch (e) {
      print("MSAL login error: $e");
      return null;
    }
  }

  Future<void> signOut() async {
    await pca.logout();
  }

}