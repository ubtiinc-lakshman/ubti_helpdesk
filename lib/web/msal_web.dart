@JS()
library msal_web;

import 'dart:js_util' as js_util;

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:js/js.dart';

@JS('microsoftWebLogin')
external Object microsoftWebLoginJS(String clientId, String authority);

Future<String?> microsoftWebLogin() async {
  final clientId = dotenv.env['CLIENT_ID']!;
  final authority = dotenv.env['AUTHORITY']!;

  try {
    final token = await js_util.promiseToFuture(
      microsoftWebLoginJS(clientId, authority),
    );
    if (token == null) return null;
    return token;
  } catch (e) {
    if (e.toString().contains("user_cancelled")) {
      print("MSAL login cancelled by user");
      return null;
    }
    print("MSAL login error: $e");
    return null;
  }
}
