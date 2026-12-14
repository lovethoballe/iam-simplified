# App Integration & SSO

## 🧠 Explained Simply

Without SSO, every app is a separate building with its own key. With SSO, Entra ID is the **one key card** for every building, and when someone leaves, you disable one card instead of 40.

## 🔑 Key Concepts

- **Enterprise applications** (apps your users sign in to) vs **app registrations** (apps you build)
- **Service principal:** the app's identity in your tenant
- **Protocols:** **SAML 2.0** (older enterprise apps), **OpenID Connect** (sign-in), **OAuth 2.0** (delegated API access)
- **Tokens:** ID token, access token, refresh token; claims inside them
- **SCIM provisioning:** automatically create/disable users in SaaS apps
- **Consent:** user vs admin consent; restrict user consent to stop risky apps
- **Managed identities:** Azure resources signing in without secrets
- **Secrets & certificates:** expire, so track and rotate them

## 🛠️ Lab

**Goal:** Set up SSO for a SaaS app and register your own app.

1. **SAML SSO:** Entra admin center → *Enterprise applications* → *New application* → add a gallery app that offers a free trial and SAML/OIDC. Follow its SSO tutorial, assign one group, and sign in via `https://myapps.microsoft.com`.
2. **App registration:** register `lab-api`, create a client secret (note the expiry), and request a token:
```powershell
$body = @{
  client_id     = "<app-id>"
  client_secret = "<secret>"
  scope         = "https://graph.microsoft.com/.default"
  grant_type    = "client_credentials"
}
$token = Invoke-RestMethod -Method Post -Body $body `
  -Uri "https://login.microsoftonline.com/<tenant-id>/oauth2/v2.0/token"
$token.access_token
```
3. Paste the token into [jwt.ms](https://jwt.ms) and read its claims (`aud`, `iss`, `roles`).
4. Set **user consent** to *Do not allow* (or verified publishers only).

## 💼 On the Job

- Onboard a new SaaS app with SSO + SCIM for the sales team
- Report on app secrets expiring in the next 30 days
- Ticket: "I can't see the app in My Apps" → check user/group assignment

## 🎤 Interview Questions

1. What's the difference between SAML and OIDC?
2. Enterprise application vs app registration?
3. What is SCIM?
4. What is a managed identity?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Identity Governance](../10-identity-governance/)
