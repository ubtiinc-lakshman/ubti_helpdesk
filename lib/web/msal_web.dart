import 'dart:html';
import 'dart:js_util';

import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:js/js.dart';

import 'js_interop.dart';

@JS('microsoftWebLogin')
external Object microsoftWebLoginJS();

@JS('microsoftWebLogout')
external Object microsoftWebLogoutJS();

@JS('microsoftAcquireTokenSilent')
external Object microsoftAcquireTokenSilentJS();

@JS('graphApiGet')
external Object graphApiGetJS(String url, String accessToken);

@JS()
Future<String?> microsoftWebLogin() async {
  debugPrint("Ranjith: microsoftWebLogin called");
  setupMSALListener();

  int tries = 0;
  while (tries < 10) {
    if (hasProperty(globalThis, 'microsoftWebLogin')) break;
    await Future.delayed(const Duration(milliseconds: 100));
    tries++;
  }
  debugPrint("Ranjith: tries $tries");

  if (tries == 10) return null;
  debugPrint("Ranjith: microsoftWebLogin called done ");
  debugPrint("Ranjith: microsoftWebLogin ");
  String? accessToken;
  try {
    var token = await promiseToFuture(
      microsoftWebLoginJS(),
    );
    debugPrint("Ranjith: got token microsoftWebLogin ");

    return token.toString();
  } catch (e) {
    String errorMessage;
    try {
      errorMessage = getProperty(e, 'message') ?? e.toString();
    } catch (_) {
      errorMessage = e.toString();
    }

    if (errorMessage.contains("user_cancelled")) {
      debugPrint("MSAL login cancelled by user");
      return null;
    }

    debugPrint("MSAL login error: $errorMessage");
    return null;
  }
}

@JS()
Future<bool> microsoftLogout() async {
  try {
    await promiseToFuture(
      microsoftWebLogoutJS(),
    );
    return true;
  } catch (_) {
    return false;
  }
}

@JS()
Future<String?> microsoftSilentToken() async {
  try {
    final token = await promiseToFuture(
      microsoftAcquireTokenSilentJS(),
    );
    return token.toString();
  } catch (_) {
    return null;
  }
}

// Call Graph API
@JS()
Future<Map<String, dynamic>?> graphGet(String url, String accessToken) async {
  try {
    final result = await promiseToFuture(graphApiGetJS(url, accessToken));
    if (result == null) return null;
    return Map<String, dynamic>.from(jsify(result) as Map);
  } catch (e) {
    debugPrint('Graph API error: $e');
    return null;
  }
}

@JS()
Future<String?> loginWithMicrosoft() async {
  String clientId = dotenv.env['CLIENT_ID']!;
  String authority = dotenv.env['AUTHORITY']!;
  debugPrint("Ranjith: microsoftWebLogin $clientId, $authority");
  // Wait until JS is initialized
  while (getProperty(window, 'microsoftLoginReady') != true) {
    await Future.delayed(const Duration(milliseconds: 200));
  }
  debugPrint("SDK Ready. Calling JS login...");
  String? accessToken;
  final success = triggerMicrosoftLoginJS(clientId, authority);
  debugPrint("Login triggered: $success");
  window.onMessage.listen((event) {
    if (event.data is Map && event.data['type'] == 'MS_LOGIN') {
      final result = event.data['payload'];
      debugPrint("Microsoft Login Success:");
      debugPrint(result);

      accessToken = result["accessToken"];
      final idToken = result["idToken"];
      final email = result["account"]["username"];
      final name = result["idTokenClaims"]["name"];
      //return result["accessToken"];
    }
  });
  return accessToken;
}

@JS()
void setupMSALListener() {
  window.onMessage.listen((event) {
    if (event.data is Map && event.data['type'] == 'MS_LOGIN') {
      final result = event.data['payload'];

      final accessToken = result["accessToken"];
      final idToken = result["idToken"];
      final email = result["account"]["username"];
      final name = result["idTokenClaims"]["name"];
      debugPrint(idToken);
      debugPrint(email);
      debugPrint(name);
      print("MSAL Login Success: $email");

      window.location.href = "https://ubtiincpoint.web.app/chat";
    }
  });
}
