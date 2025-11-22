
require('dotenv').config();

const clientId = process.env.CLIENT_ID;
const authority = process.env.AUTHORITY;

const msalConfig = {
    auth: {
        clientId: clientId,
        authority: authority,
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
