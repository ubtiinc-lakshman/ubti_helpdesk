// web/msal_web.js

// Make sure globalThis is available
const _g = typeof window !== "undefined" ? window : globalThis;

/**
 * Initialize MSAL instance
 */
_g.createMsalInstance = function() {
  const cfg = _g._msalConfig;
  if (!cfg) throw new Error("_msalConfig is missing");
  if (!cfg.clientId) throw new Error("clientId missing");
  if (!cfg.authority) throw new Error("authority missing");

  return new _g.msal.PublicClientApplication({
    auth: {
      clientId: cfg.clientId,
      authority: cfg.authority,
      redirectUri: cfg.redirectUri
    }
  });
};

/**
 * Popup Login
 */
_g.microsoftWebLogin = async function() {
  const instance = _g.createMsalInstance();
  try {
    const result = await instance.loginPopup({
      scopes: _g._msalConfig.scopes
    });

    // send to Flutter Web listener
    window.postMessage(
      { type: "MS_LOGIN", payload: result },
      "*"
    );

    return result.accessToken ?? '';

  } catch (e) {
    window.postMessage(
      { type: "MS_LOGIN_ERROR", payload: e },
      "*"
    );
    throw e;
  }
};


/**
 * Logout
 */
_g.microsoftWebLogout = async function() {
  const instance = _g.createMsalInstance();
  try {
    await instance.logoutPopup();
    return true;
  } catch (e) {
    console.error('MSAL logout error', e);
    return false;
  }
};


/**
 * Acquire Silent Token
 */
_g.microsoftAcquireTokenSilent = async function() {
  const instance = _g.createMsalInstance();
  try {
    const accounts = instance.getAllAccounts();
    if (!accounts || accounts.length === 0) throw new Error('No account found');

    const silentRequest = {
      account: accounts[0],
      scopes: _g._msalConfig.scopes
    };
    const result = await instance.acquireTokenSilent(silentRequest);
    return result.accessToken ?? '';
  } catch (e) {
    console.warn('Silent token acquisition failed', e);
    throw e;
  }
};
/**
 * Call Graph API
 */
_g.graphApiGet = async function(url, accessToken) {
  if (!accessToken) throw new Error('Access token required');
  const resp = await fetch(url, {
    headers: { Authorization: 'Bearer ' + accessToken }
  });
  if (!resp.ok) throw new Error('Graph API error: ' + resp.status);
  return await resp.json();
};


