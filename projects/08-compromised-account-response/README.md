# Project 08: Compromised Account Response

## 📋 The business problem

Identity Protection flags a high-risk sign-in for a finance user from an unfamiliar country, followed by a new inbox rule. You're on call.

## ✅ Requirements

- A written runbook anyone on the team can follow
- Containment within 15 minutes
- Evidence collected before cleanup

## 🛠️ Steps

1. **Contain (in the Entra admin center):** **Users → select the user → Revoke sessions**; **Reset password** (for synced users, reset it in AD instead); **Edit properties → Settings → untick Account enabled** to block sign-in if needed.
   *Later, automate with* `Revoke-MgUserSignInSession` *and* `Update-MgUser -AccountEnabled:$false`.
2. **Investigate:** **Monitoring & health → Sign-in logs** filtered to the user (IP, location, app, Conditional Access result); **Audit logs** filtered to the user (MFA method added? app consent granted?); the mailbox's **inbox rules** in Exchange admin center.
3. **Eradicate:** **Users → the user → Authentication methods** → delete methods the user doesn't recognise; remove malicious inbox rules; **Enterprise applications → User consent** → remove suspicious app consents; then **Require re-register multifactor authentication**.
4. **Recover:** unblock the user, confirm with them, and keep watching their sign-ins.
5. **Learn:** write a short post-incident report and one control to stop it happening again (e.g. phishing-resistant MFA for finance).

## 🔍 Prove it works

- A completed runbook in `RUNBOOK.md`
- A sample incident timeline from your lab

## 📄 On your CV

> Wrote and tested an identity incident response runbook for compromised accounts in Microsoft Entra ID, covering containment, investigation and recovery.
