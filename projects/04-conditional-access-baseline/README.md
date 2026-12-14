# Project 04: Conditional Access Baseline

## 📋 The business problem

Leadership read about account takeovers. You've been asked to require MFA, block legacy authentication and protect admin accounts without locking anyone out.

## ✅ Requirements

- 2 break-glass accounts, excluded from all policies
- Policies CA001–CA004 from module 08
- Every policy tested in report-only mode for at least a week
- A rollback plan

## 🛠️ Steps

1. Create and document the break-glass accounts.
2. Create CA001–CA004 in report-only mode (see [module 08](../../08-authentication-and-conditional-access/)).
3. Review the sign-in logs and the Conditional Access insights workbook for impact.
4. Communicate the change to users, then switch policies to **On** one at a time.
5. Write a one-page summary for leadership: what changed, impact, risk reduced.

## 🔍 Prove it works

- Sign-in logs show the policies applied
- Legacy auth sign-ins are blocked
- Break-glass sign-in still works (test, then alert on it)

## 📄 On your CV

> Designed and rolled out a Conditional Access baseline (MFA for all users, admin protection, legacy auth blocked) using report-only testing and break-glass accounts, with zero lockouts.
