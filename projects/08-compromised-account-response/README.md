# Project 08: Compromised Account Response

## 📋 The business problem

Identity Protection flags a high-risk sign-in for a finance user from an unfamiliar country, followed by a new inbox rule. You're on call.

## ✅ Requirements

- A written runbook anyone on the team can follow
- Containment within 15 minutes
- Evidence collected before cleanup

## 🛠️ Steps

1. **Contain:** revoke sessions (`Revoke-MgUserSignInSession`), reset the password (and in AD for synced users), block sign-in if needed.
2. **Investigate:** sign-in logs (IP, location, app, CA result), audit logs (MFA method added? inbox rules? app consent?).
3. **Eradicate:** remove attacker MFA methods, malicious inbox rules and app consents; re-register MFA with the real user.
4. **Recover:** unblock the user, confirm with them, and keep watching their sign-ins.
5. **Learn:** write a short post-incident report and one control to stop it happening again (e.g. phishing-resistant MFA for finance).

## 🔍 Prove it works

- A completed runbook in `RUNBOOK.md`
- A sample incident timeline from your lab

## 📄 On your CV

> Wrote and tested an identity incident response runbook for compromised accounts in Microsoft Entra ID, covering containment, investigation and recovery.
