@JS()
library msal_web;

import 'dart:js_util' as js_util;

import 'package:js/js.dart';

@JS('microsoftWebLogin')
external Object microsoftWebLoginJS(); // JS async returns Promise

/// Cross-platform friendly function
Future<String?> microsoftWebLogin() async {
  try {
    // Convert JS Promise to Dart Future
    final result = await js_util.promiseToFuture(microsoftWebLoginJS());
    if (result == null) return null;

    // MSAL login returns accessToken string
    return result.toString();
  } catch (e) {
    print("Web MSAL login error: $e");
    return null;
  }
}
