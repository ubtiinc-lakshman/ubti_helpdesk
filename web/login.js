
window.microsoftLoginReady = false;

window.initializeMicrosoftSDK = function () {
  console.log("initializeMicrosoftSDK() called");

 window.microsoftLoginReady = true;

  console.log("initializeMicrosoftSDK() completed");
};


window.triggerMicrosoftLogin = function (clientId, authority) {
console.log("triggerMicrosoftLogin");
  if (!window.microsoftLoginReady) {
    console.log("SDK not ready!");
    return false;
  }

  // Example Microsoft login code
  const msalConfig = {
    auth: {
      clientId: clientId,
      authority: authority,
      redirectUri: window.location.origin
    },
  };

  const msalInstance = new msal.PublicClientApplication(msalConfig);

  msalInstance.loginPopup()
    .then(result => {
      console.log("Login success:", result);
      window.postMessage({ type: "MS_LOGIN", payload: result }, "*");
    })
    .catch(err => console.error("Login error:", err));

  return result;
};
