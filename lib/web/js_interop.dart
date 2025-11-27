@JS()
library js_interop;

import 'package:js/js.dart';

@JS('triggerMicrosoftLogin')
external bool triggerMicrosoftLoginJS(String clientId, String authority);

@JS('microsoftWebLogout')
external Object microsoftWebLogoutJS(String clientId, String authority);

@JS('microsoftAcquireTokenSilent')
external Object microsoftAcquireTokenSilentJS(
    String clientId, String authority);
