import 'package:flutter/foundation.dart';

import '../mobile/msal_mobile.dart';
import '../web/msal_web.dart';

class MicrosoftAuthService {
  final mobile = MsalMobile();

  /// Cross-platform Microsoft login
  Future<String?> signIn() async {
    if (kIsWeb) {
      // WEB → Use MSAL Browser (popup login)
      final token = await microsoftWebLogin();
      print("Web MSAL token: $token");
      return token;
    } else {
      // MOBILE → Use MSAL Native SDK
      return await mobile.login();
    }
  }

  /// 🚀 Logout Method
  Future<void> signOut() async {
    await mobile.signOut();
  }
}
