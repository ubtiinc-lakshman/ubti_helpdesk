
window.microsoftLoginReady = false;

window.initializeMicrosoftSDK = function () {
  console.log("initializeMicrosoftSDK() called");

  /*const script = document.createElement("script");
  script.src = "https://alcdn.msauth.net/browser/2.25.1/js/msal-browser.min.js";*/
 window.microsoftLoginReady = true;
  /*script.onload = function () {
    window.microsoftLoginReady = true;
    console.log("Microsoft SDK Loaded Successfully");
  };

  script.onerror = function () {
    console.error("Failed to load Microsoft SDK");
  };
*/
 // document.head.appendChild(script);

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
