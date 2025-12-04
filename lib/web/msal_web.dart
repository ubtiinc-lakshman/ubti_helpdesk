import 'dart:async';
import 'dart:html';
import 'dart:js_util';

import 'package:flutter/cupertino.dart';
import 'package:js/js.dart';

@JS('microsoftWebLogin')
external Object microsoftWebLoginJS();

@JS('microsoftWebLoginNew')
external Object microsoftWebLoginNew(String redirectUri);

@JS('microsoftWebLogout')
external Object microsoftWebLogoutJS();

@JS('microsoftAcquireTokenSilent')
external Object microsoftAcquireTokenSilentJS();

@JS('graphApiGet')
external Object graphApiGetJS(String url, String accessToken);

@JS()
Future<String?> microsoftWebLogin() async {
  debugPrint("Ranjith: microsoftWebLogin called");
  // setupMSALListener();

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

Future<String?> login() async {
  final completer = Completer<String?>();

  final sub = window.onMessage.listen((event) {
    final data = event.data;
    if (data is Map) {
      if (data['type'] == 'msal_redirect_result') {
        completer.complete(data['payload']?['accessToken']);
      } else if (data['type'] == 'msal_redirect_error') {
        completer.complete(null);
      }
    }
  });

  try {
    final token = await promiseToFuture<String?>(microsoftWebLoginJS());
    if (!completer.isCompleted) {
      completer.complete(token);
    }
  } catch (_) {
    if (!completer.isCompleted) completer.complete(null);
  }

  final result = await completer.future;
  await sub.cancel();
  return result;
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
void setupMSALListener() {
  window.onMessage.listen((event) {
    if (event.data is Map && event.data['type'] == 'MS_LOGIN') {
      final result = event.data['payload'];

      final accessToken = result["accessToken"];
      final idToken = result["idToken"];
      final email = result["account"]["username"];
      final name = result["idTokenClaims"]["name"];
      print("setupMSALListener: $idToken");
      print("email: $email");
      print("name: $name");
      print("MSAL Login Success: $email");

      // window.location.href = "https://ubtiincpoint.web.app/chat";
    }
  });
}
