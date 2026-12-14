# Project 05: SSO + Provisioning for a SaaS App

## 📋 The business problem

The sales team uses a SaaS app with separate passwords. Leavers keep access because nobody remembers to remove them.

## ✅ Requirements

- SSO through Entra ID (SAML or OIDC)
- Access granted by group, not by user
- SCIM provisioning creates and disables accounts automatically

## 🛠️ Steps

1. Pick a gallery app with a free trial that supports SSO and SCIM.
2. Configure SSO following its Entra tutorial.
3. Assign the `Sales` group.
4. Configure automatic provisioning (SCIM) and run an on-demand provision.
5. Remove a user from the group and confirm they're disabled in the app.

## 🔍 Prove it works

- A user signs in through My Apps without a separate password
- Provisioning logs show create and disable events

## 📄 On your CV

> Integrated a SaaS application with Microsoft Entra ID using SAML SSO and SCIM provisioning, automating access removal for leavers.
