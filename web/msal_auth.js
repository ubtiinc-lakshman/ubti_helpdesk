// web/msal_web.js

window.microsoftWebLogin = async function(clientId, authority) {
  const msalConfig = {
    auth: {
      clientId: clientId,
      authority: authority,
      redirectUri: window.location.origin, // must match Azure registration
    }
  };

  const msalInstance = new msal.PublicClientApplication(msalConfig);

  try {
    // Popup login to avoid redirect issues
    const result = await msalInstance.loginPopup({
      scopes: ["openid", "profile", "email"]
    });
    return result.accessToken; // just the token
  } catch (error) {
    console.error("MSAL Web login error:", error);
    throw error; // Dart will handle cancellation/errors
  }
};



