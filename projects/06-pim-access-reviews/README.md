# Project 06: PIM & Access Reviews Rollout

## 📋 The business problem

An audit found 9 permanent Global Administrators. You need to remove standing admin access and prove that access is reviewed regularly.

## ✅ Requirements

- No permanent privileged roles except break-glass
- Role activation requires MFA, justification and a time limit; Global Admin requires approval
- Quarterly access reviews of all privileged roles

## 🛠️ Steps

1. Inventory current role assignments (export them).
2. Convert permanent assignments to **eligible** in PIM.
3. Configure role settings: max duration, MFA, justification, approval.
4. Create quarterly access reviews for privileged roles.
5. Write a short runbook: how admins activate roles.

## 🔍 Prove it works

- PIM shows zero permanent privileged assignments
- Audit log shows an activation with justification
- A completed access review with results

## 📄 On your CV

> Eliminated standing privileged access with Microsoft Entra PIM and introduced quarterly access reviews, closing an audit finding.
