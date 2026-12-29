---
inclusion: always
---

# Security and Privacy — Baseline

## Authentication and Sessions

[to be completed by the AI engineer]

## Resource-Level Authorization

[to be completed by the AI engineer]

## Input Validation

[to be completed by the AI engineer]

## Untrusted Data

[to be completed by the AI engineer]

## Secrets and Configuration

- Never store secrets in the repository. Use environment variables only.
- `.env.example` documents every required variable without real values.
- In production, keep the `.env` file outside the web root, set permissions to `600`, and assign ownership to the Node.js process.

## Privacy (GDPR)

[to be completed by the AI engineer]

## Dependencies

- Pin versions in `package.json` (do not use `^` in production).
- Run `npm audit` in the security/DevOps spec, not in the initial CI pipeline.

