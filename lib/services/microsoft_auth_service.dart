import 'package:flutter/foundation.dart';

import '../mobile/msal_mobile.dart';
import '../web/msal_web.dart';

class MicrosoftAuthService {
  final String clientId;
  final String authority;

  late final MsalMobile mobile;

  MicrosoftAuthService({
    required this.clientId,
    required this.authority,
  }) {
    // Assign values to MsalMobile
    mobile = MsalMobile(
      clientId: clientId,
      authority: authority,
    );
  }

  /// Cross-platform Microsoft login
  Future<String?> signIn() async {
    if (!kIsWeb) {
      print("Ranjith: mobile login");
      return await mobile.login();
    }

    print("Ranjith: kIsWeb login");

    String? token = await microsoftWebLogin();
    print("Ranjith: Web MSAL token $token");

    return token; // could be null if user cancelled or error occurred
  }

  /// 🚀 Logout Method
  Future<void> signOut() async {
    await mobile.signOut();
  }
}
