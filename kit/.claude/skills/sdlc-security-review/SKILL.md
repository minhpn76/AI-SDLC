---
name: sdlc-security-review
description: Use before shipping features involving auth, payments, PII, or sensitive operations. Conducts security checklist, threat modeling, and gates high-risk features.
---

# Security Review (Before Ship)

Security gate between Verify and Ship for features involving authentication, payments, PII, or sensitive operations.

## When to Use

- Feature handles money/transactions
- Feature touches authentication/authorization
- Feature processes PII (personal identifiable information)
- Feature integrates third-party APIs with credentials
- Feature allows file upload
- Feature has admin/elevated privileges
- Tech Lead requests security review

## Security Review Flow

```
1. /sdlc-security-review classify <feature>
   → Risk level: Low | Medium | High | Critical

2. If Medium+:
   /sdlc-security-review checklist <feature>
   → Security checklist based on risk

3. If High+:
   /sdlc-security-review threat-model <feature>
   → Threat modeling (STRIDE)

4. /sdlc-security-review approve <feature>
   → Gate pass/fail decision
```

## Risk Classification

### Risk Matrix

| Feature Type | Data Sensitivity | Risk Level |
|--------------|------------------|------------|
| Transfers money | High | Critical |
| Reads payment history | High | High |
| Updates user profile (no PII) | Low | Low |
| Uploads documents | Medium | Medium |
| Admin panel access | High | High |
| Public content display | Low | Low |
| OAuth integration | Medium | Medium |

### Classification Questions

**Data handled:**
- [ ] Credit card numbers
- [ ] Bank account details
- [ ] Social security numbers
- [ ] Passwords/secrets
- [ ] PII (name, address, email, phone)
- [ ] Financial transactions
- [ ] Health records

**Operations allowed:**
- [ ] Transfer money
- [ ] Change permissions
- [ ] Delete data
- [ ] Access admin panel
- [ ] Modify other users' data
- [ ] Execute code/scripts

**External access:**
- [ ] Public endpoint (no auth)
- [ ] Third-party API integration
- [ ] File upload/download
- [ ] Webhook receiver

**Risk Level:**
- Any 2+ from "Data handled" → Critical
- Any 2+ from "Operations allowed" → High
- Any 1 from "External access" + 1 from "Data handled" → High
- Otherwise → Low or Medium

## Security Checklist

### All Features (Low Risk)

- [ ] **Input validation:** All user inputs validated (type, length, format)
- [ ] **Output encoding:** HTML/JS/SQL properly escaped
- [ ] **Error messages:** Don't leak sensitive info (stack traces, DB errors)
- [ ] **Logging:** Log security events (login, permission changes), don't log secrets
- [ ] **HTTPS only:** All endpoints use HTTPS
- [ ] **CORS:** Correct CORS policy (not wildcard `*`)

### Medium Risk Features

All Low + these:

- [ ] **Authentication:** JWT/session properly validated on every request
- [ ] **Authorization:** User can only access their own data
- [ ] **Rate limiting:** Prevent brute force (login, API calls)
- [ ] **CSRF protection:** Anti-CSRF tokens for state-changing operations
- [ ] **File upload:** Validate file type, size, scan for malware
- [ ] **PII handling:** PII masked in logs, encrypted at rest
- [ ] **Third-party API:** API keys stored in secrets manager, not code

### High Risk Features

All Medium + these:

- [ ] **Sensitive operations:** Require re-authentication (change password, transfer money)
- [ ] **Transaction integrity:** Idempotency keys prevent double-submit
- [ ] **Audit logging:** All sensitive operations logged with user ID, IP, timestamp
- [ ] **Privilege escalation:** Admin actions require separate auth check
- [ ] **Data encryption:** PII encrypted at rest (AES-256)
- [ ] **Secrets rotation:** API keys/tokens rotated regularly
- [ ] **SQL injection:** Use parameterized queries, no string concatenation

### Critical Risk Features (Fintech)

All High + these:

- [ ] **PCI DSS compliance:** If handling card data
- [ ] **Fraud detection:** Anomaly detection (unusual amounts, locations)
- [ ] **Transaction limits:** Per-user daily/monthly limits enforced
- [ ] **Two-factor auth:** Required for high-value transactions
- [ ] **Rollback capability:** Can reverse fraudulent transactions
- [ ] **Compliance logging:** Retain audit logs per regulation (7 years for financial)
- [ ] **Penetration test:** Third-party security audit completed

## Threat Modeling (STRIDE)

For High+ risk features, use STRIDE framework:

### STRIDE Framework

| Threat | Question | Mitigation |
|--------|----------|------------|
| **S**poofing | Can attacker impersonate user? | Strong auth (JWT + refresh token) |
| **T**ampering | Can attacker modify data in transit? | HTTPS, integrity checks |
| **R**epudiation | Can user deny action? | Audit logs with digital signature |
| **I**nformation Disclosure | Can attacker access sensitive data? | Encryption, access control |
| **D**enial of Service | Can attacker make service unavailable? | Rate limiting, load balancing |
| **E**levation of Privilege | Can attacker gain admin access? | Least privilege, separate admin auth |

### Threat Model Template

```markdown
# Threat Model: <Feature Name>

## Assets
- User wallet balances
- Transaction history
- Authentication tokens

## Attack Surfaces
- API endpoint: POST /wallets/transfer
- Mobile app: TransferScreen
- Database: wallets table, transactions table

## Threats (STRIDE)

### Spoofing
**Threat:** Attacker steals JWT token, impersonates user
**Impact:** Transfer money from victim's wallet
**Likelihood:** Medium
**Mitigation:**
- JWT short expiry (15 min)
- Refresh token rotation
- Anomaly detection (unusual IP, device)
**Status:** Mitigated

### Tampering
**Threat:** Man-in-middle modifies transfer amount
**Impact:** Wrong amount transferred
**Likelihood:** Low (HTTPS)
**Mitigation:**
- HTTPS enforced
- Request signing (HMAC)
**Status:** Mitigated

### Repudiation
**Threat:** User denies making transfer
**Impact:** Dispute, refund request
**Likelihood:** Medium
**Mitigation:**
- Audit log: user ID, IP, device, timestamp
- Email confirmation sent
- Transaction ID provided
**Status:** Mitigated

### Information Disclosure
**Threat:** Attacker accesses other users' transaction history
**Impact:** Privacy breach, competitive intelligence
**Likelihood:** Medium
**Mitigation:**
- Authorization check: user can only see own transactions
- PII masked in logs
- Rate limiting on list endpoints
**Status:** Mitigated

### Denial of Service
**Threat:** Attacker floods transfer endpoint
**Impact:** Service unavailable
**Likelihood:** High (public API)
**Mitigation:**
- Rate limit: 10 transfers/min per user
- CAPTCHA after 5 failed attempts
- WAF rules
**Status:** Mitigated

### Elevation of Privilege
**Threat:** Regular user gains admin access to approve transactions
**Impact:** Fraud, unauthorized transfers
**Likelihood:** Low
**Mitigation:**
- Separate admin auth (different token)
- Admin endpoints on different subdomain
- Admin actions require 2FA
**Status:** Mitigated

## Residual Risks
- Social engineering (phishing user credentials) — user education
- Insider threat (employee fraud) — background checks, access logs

## Security Testing Plan
- [ ] Penetration test by external firm
- [ ] Automated security scan (OWASP ZAP)
- [ ] Manual testing: SQL injection, XSS, CSRF
- [ ] Load test: verify rate limiting works
```

## Security Testing

### Automated Tests

```bash
# OWASP ZAP scan
zap-cli quick-scan https://staging.app.com

# Dependency vulnerability scan
npm audit
# or
snyk test

# Secrets scanning
trufflehog --regex --entropy=False .

# Static analysis
semgrep --config=auto .
```

### Manual Testing Checklist

- [ ] **SQL Injection:** Try `' OR '1'='1` in inputs
- [ ] **XSS:** Try `<script>alert(1)</script>` in inputs
- [ ] **CSRF:** Make request without CSRF token
- [ ] **IDOR:** Try accessing other user's ID in URL
- [ ] **Broken Auth:** Try expired/invalid JWT token
- [ ] **File Upload:** Try uploading PHP/JSP file
- [ ] **Rate Limiting:** Send 100 requests in 1 second

## Security Review Document

```markdown
# Security Review: <Feature Name>

Date: YYYY-MM-DD
Reviewer: <Security Lead or Senior Dev>
Risk Level: Low | Medium | High | Critical

## Feature Summary
Transfer money between user's own wallets.

## Risk Classification ✅
- [x] Transfers money → Critical risk
- [x] Handles financial data → High sensitivity
- **Risk Level: Critical**

## Security Checklist ✅

### All Features (Low Risk)
- [x] Input validation: amount > 0, wallets exist
- [x] Output encoding: all responses JSON-encoded
- [x] Error messages: generic "Transfer failed", no stack traces
- [x] Logging: logs transaction ID, not wallet IDs
- [x] HTTPS only: enforced in nginx config
- [x] CORS: whitelist app.example.com only

### Medium Risk
- [x] Authentication: JWT validated on every request
- [x] Authorization: user can only transfer from own wallets
- [x] Rate limiting: 10 transfers/min per user
- [x] CSRF protection: double-submit cookie pattern
- [x] PII handling: wallet IDs hashed in logs
- [x] Third-party API: none used

### High Risk
- [x] Sensitive operations: requires re-auth for > $1000
- [x] Transaction integrity: idempotency key prevents duplicates
- [x] Audit logging: user ID, IP, timestamp, amount logged
- [x] Privilege escalation: regular user cannot approve own transaction
- [x] Data encryption: wallet balances encrypted at rest (AES-256)
- [x] Secrets rotation: DB credentials rotated monthly
- [x] SQL injection: Sequelize ORM with parameterized queries

### Critical Risk (Fintech)
- [x] PCI DSS: N/A (no card data)
- [x] Fraud detection: alert if > $10k in 1 hour
- [x] Transaction limits: $50k daily per user
- [x] Two-factor auth: required for > $5k
- [x] Rollback capability: admin can reverse transaction
- [x] Compliance logging: 7-year retention
- [ ] Penetration test: scheduled for Dec 2026

## Threat Model ✅

See [threat-model-transfer.md](../threat-models/transfer.md)

**Summary:**
- 6 threats identified (STRIDE)
- All mitigated to acceptable level
- 2 residual risks (social engineering, insider threat)

## Security Testing ✅

### Automated
- [x] OWASP ZAP: 0 high/critical findings
- [x] npm audit: 0 vulnerabilities
- [x] Semgrep: 2 warnings (false positives)

### Manual
- [x] SQL injection: no vulnerable endpoints
- [x] XSS: output properly escaped
- [x] CSRF: token validated
- [x] IDOR: authorization check prevents
- [x] Broken auth: expired tokens rejected
- [x] Rate limiting: works correctly

## Findings

### High: Missing 2FA for high-value transfers
**Status:** Fixed
**Fix:** Added 2FA requirement for transfers > $5k

### Medium: Wallet IDs logged in plaintext
**Status:** Fixed
**Fix:** Hash wallet IDs before logging

### Low: CORS allows all subdomains
**Status:** Accepted risk
**Reason:** All subdomains are under our control

## Gate Decision: ✅ PASS

**Conditions:**
- All Critical/High findings resolved
- Penetration test scheduled (not blocking for v1)
- All checklists completed

**Approved by:** Security Lead (or Senior Dev if no dedicated security)
**Date:** 2026-11-04

## Post-Ship Monitoring

- [ ] Monitor fraud detection alerts daily
- [ ] Review audit logs weekly
- [ ] Re-test after any auth changes
- [ ] Penetration test Q1 2027
```

## Common Vulnerabilities to Check

### OWASP Top 10 (2021)

1. **Broken Access Control:** User can access other user's data
2. **Cryptographic Failures:** Secrets in code, weak encryption
3. **Injection:** SQL, XSS, command injection
4. **Insecure Design:** No threat model, security not in requirements
5. **Security Misconfiguration:** Default passwords, debug mode on
6. **Vulnerable Components:** Outdated dependencies (npm audit)
7. **Authentication Failures:** Weak password policy, no rate limiting
8. **Software Integrity Failures:** No code signing, supply chain attack
9. **Logging Failures:** No audit logs, logs contain secrets
10. **SSRF:** Server-side request forgery (fetch user-provided URL)

## Integration with Other Skills

### During `/sdlc-page-spec`

Add security section to spec:

```markdown
## Security Requirements

- Authentication: JWT required
- Authorization: User can only access own data
- Data sensitivity: High (financial transactions)
- Security review: Required before ship
```

### During `/sdlc-verify`

Add security layer (optional, for high-risk features):

**Layer 6: Security**
- Run automated security tests (OWASP ZAP, npm audit)
- Manual testing per checklist
- Security review document approved

### Before `/sdlc-ship`

Block ship if:
- Security review not completed (High+ risk)
- Critical/High findings unresolved
- Penetration test required but not done

## When to Skip Security Review

**Can skip for:**
- Low risk features (public content, read-only)
- Internal tools (not user-facing)
- Features that don't handle sensitive data

**Still do basic checklist** but no formal review gate.

## Security Review SLA

| Risk Level | Review Time | Approver |
|------------|-------------|----------|
| Low | None (self-service checklist) | Dev |
| Medium | 1 day | Senior Dev |
| High | 2 days | Security Lead or Senior Dev |
| Critical | 3 days + pen test | Security Lead + External Audit |

## Example: Low Risk Feature (Skip Review)

**Feature:** Display list of blog posts

**Risk:** Low (public content, read-only)

**Checklist:**
- [x] Input validation (pagination params)
- [x] Output encoding (HTML escaped)
- [x] Rate limiting (100 req/min)

**Decision:** No formal review needed, proceed to ship.

---

## Example: Critical Risk Feature (Full Review)

**Feature:** Transfer money between wallets

**Risk:** Critical (financial transaction)

**Process:**
1. Security checklist (all 3 levels) ✅
2. Threat model (STRIDE) ✅
3. Automated security tests ✅
4. Manual penetration testing ✅
5. Security review document ✅

**Decision:** Approved with conditions (pen test in Q1).

---

## Post-Ship Security

After shipping high-risk features:

1. **Monitor alerts:** Fraud detection, rate limit violations
2. **Review logs:** Weekly audit log review
3. **Incident response:** Have plan for security breach
4. **Updates:** Patch vulnerabilities within 7 days (critical) or 30 days (high)
5. **Re-review:** After any major change to auth/payment logic
