import 'package:msal_flutter/msal_flutter.dart';

class MsalMobile {
  static const clientId = "d5a4b118-30d4-4267-9dcf-155588932b05";
  static const authority = "https://login.microsoftonline.com/common";
  static final scopes = ["openid", "profile", "email"];
  static const String redirectUri =
      "https://ubti-stage-df-admin.azurewebsites.net/auth/login";
  static const String tenantId = "common";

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
