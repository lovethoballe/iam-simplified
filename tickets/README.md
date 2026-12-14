# 🎫 Real-World Identity Tickets

The work you'll actually do in your first IAM, helpdesk or sysadmin role. Each ticket: **what to check**, **how to fix it**, and **what not to do**.

| # | Ticket | Where |
|---|---|---|
| T01 | "I'm locked out" | AD |
| T02 | "I forgot my password" | AD / Entra |
| T03 | "New starter on Monday" | AD / Entra |
| T04 | "Employee left today" | AD / Entra |
| T05 | "I need access to the Finance folder" | AD |
| T06 | "I got a new phone and can't do MFA" | Entra |
| T07 | "I'm blocked when signing in" | Entra |
| T08 | "My name/title is wrong in Teams" | Hybrid |
| T09 | "Please invite our contractor" | Entra |
| T10 | "I can't see the app in My Apps" | Entra |
| T11 | "Our app's secret expired" | Entra |
| T12 | "Security alert: risky sign-in" | Entra |

---

### T01: "I'm locked out"
- **Check:** `Get-ADUser jdoe -Properties LockedOut, BadLogonCount, LastBadPasswordAttempt`. Find the lockout source in event **4740** on the PDC emulator (often an old phone or mapped drive with a saved password).
- **Fix:** `Unlock-ADAccount jdoe`, then remove the stale saved credential.
- **Don't:** unlock it repeatedly without finding the source.

### T02: "I forgot my password"
- **Check:** verify the person's identity first (callback, manager, ID check). This is how social engineering attacks start.
- **Fix:** AD: `Set-ADAccountPassword -Reset` + `-ChangePasswordAtLogon $true`. Cloud: reset in Entra or point them to SSPR.
- **Don't:** reset a password based only on an email or a call from an unknown number.

### T03: "New starter on Monday"
- **Fix:** run the joiner process ([project 01](../projects/01-joiner-mover-leaver/)): account, groups by role, licence, MFA registration on day 1.
- **Don't:** "copy Bob's access". Use role-based groups instead.

### T04: "Employee left today"
- **Fix:** disable (don't delete), revoke cloud sessions, remove groups, convert mailbox if needed, move to `Disabled` OU, delete after the retention period.
- **Don't:** wait until Friday. Leaver access should end the same day.

### T05: "I need access to the Finance folder"
- **Check:** approval from the folder/data owner.
- **Fix:** add the user to the right **Global** group (AGDLP). They sign out and in again to refresh their token.
- **Don't:** add users directly to folder permissions.

### T06: "I got a new phone and can't do MFA"
- **Check:** verify identity strongly. Attackers love this request.
- **Fix:** Entra → user → *Authentication methods* → require re-registration of MFA (or issue a Temporary Access Pass).
- **Don't:** disable MFA "just for today".

### T07: "I'm blocked when signing in"
- **Check:** Entra **sign-in logs** → the failed sign-in → *Conditional Access* tab shows which policy blocked it and why (location, device, legacy client).
- **Fix:** fix the cause (compliant device, correct app, MFA registration), not the policy.
- **Don't:** exclude the user from the policy without approval.

### T08: "My name/title is wrong in Teams"
- **Check:** is the user synced from AD (*On-premises sync enabled = Yes*)?
- **Fix:** change it in **AD**, then wait for the next sync cycle.
- **Don't:** edit synced attributes in Entra. They'll be overwritten (or blocked).

### T09: "Please invite our contractor"
- **Fix:** B2B guest invitation, added to a specific group, with an expiry (access package or access review).
- **Don't:** create a full internal account for an external person.

### T10: "I can't see the app in My Apps"
- **Check:** the user (or their group) is assigned to the enterprise application; *Assignment required* setting.
- **Fix:** add the right group to the app.

### T11: "Our app's secret expired"
- **Fix:** create a new secret/certificate in the app registration, update the app's config, then delete the old secret. Set a reminder (or report) for future expiries.
- **Better:** use a certificate or a managed identity instead of a secret.

### T12: "Security alert: risky sign-in"
- **Fix:** follow the runbook in [project 08](../projects/08-compromised-account-response/): contain → investigate → eradicate → recover → learn.
