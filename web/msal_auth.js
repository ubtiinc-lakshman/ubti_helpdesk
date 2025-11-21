
const msalConfig = {
    auth: {
        clientId: "d5a4b118-30d4-4267-9dcf-155588932b05",
        authority: "https://login.microsoftonline.com/common",
        redirectUri: window.location.origin,
    }
};

const msalInstance = new msal.PublicClientApplication(msalConfig);

async function microsoftWebLogin() {
     const result = await msalInstance.loginPopup({
         scopes: ["openid", "profile", "email"]
     });
     return result.accessToken; // just the token
 }

 window.microsoftWebLogin = microsoftWebLogin;
