---
name: sdlc-scoping
description: Use when starting a new feature request or PRD. Analyzes impact across FE/BE/QA/Infra, assesses risks, estimates effort, and produces scoping document with G-1 gate approval.
---

# Scoping (Phase 0)

Transform feature request or PRD into scoping document with impact analysis, risk assessment, and high-level estimate.

## When to Use

- Product Manager receives feature request
- PRD ready but unclear which teams affected
- Need estimate before committing to roadmap
- Tech Lead wants risk assessment before design

## Input

- Feature request (1-2 paragraphs) OR
- PRD document OR
- User story with context

## Output

```
docs/sdlc/scoping/
  SCOPE-<FEATURE>-<YYYYMMDD>.md
```

## Scoping Document Template

```markdown
# SCOPE-<FEATURE> — <Feature Name>
Date: YYYY-MM-DD
Owner: <PM Name>
Status: Draft | Reviewed | Approved

## 1. Feature Summary

One paragraph: what is being built and why.

## 2. Impact Analysis

### Frontend
- [ ] Web: <components/pages affected>
- [ ] Mobile: <screens affected>
- [ ] Shared: <new entities, utilities>

### Backend
- [ ] API: <new endpoints or changes>
- [ ] Database: <schema changes>
- [ ] Services: <new services or changes>

### QA
- [ ] Test scenarios: <count>
- [ ] Automation: <new test suites>
- [ ] Regression: <scope>

### Infrastructure
- [ ] Deployment: <changes needed>
- [ ] Monitoring: <new metrics/alerts>
- [ ] Third-party: <new integrations>

### Other Teams
- [ ] Design: <effort>
- [ ] DevOps: <effort>
- [ ] Security: <review needed?>

## 3. Dependencies

### Internal
- Feature X must complete first
- Team Y must provide API

### External
- Third-party service availability
- Legal/compliance approval

### Blockers
- What would stop this feature

## 4. Risk Assessment

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| API performance | High | Medium | Load test early |
| Third-party downtime | Medium | Low | Circuit breaker |
| Complex state mgmt | Medium | High | Spike first |

**Risk Level:** Low | Medium | High | Critical

## 5. Effort Estimate

| Team | Story Points | Days | Notes |
|------|--------------|------|-------|
| Design | 3 | 2 | Prototype + 2 screens |
| Frontend | 13 | 8 | 4 components + integration |
| Backend | 8 | 5 | 2 endpoints + migration |
| QA | 5 | 3 | Manual + automation |
| **Total** | **29** | **18** | ~4 sprints with buffer |

**Confidence:** Low | Medium | High

## 6. Alternatives Considered

### Option A: <description>
- Pros: ...
- Cons: ...
- Estimate: ...

### Option B: <description>
- Pros: ...
- Cons: ...
- Estimate: ...

**Recommendation:** Option A because <reason>

## 7. Success Metrics

- Metric 1: <measurable goal>
- Metric 2: <measurable goal>
- Metric 3: <measurable goal>

## 8. Out of Scope

Explicitly not included in this phase:
- Feature X (defer to v2)
- Platform Y (web only for v1)

## 9. Next Steps

- [ ] PM approves scope
- [ ] Tech Lead approves estimate
- [ ] Schedule design kickoff
- [ ] Create epic in Jira

## 10. Open Questions

- Q1: <question> → Owner: <name> → Due: <date>
- Q2: <question> → Owner: <name> → Due: <date>

## Gate G-1: Ready for Design

- [ ] Impact analysis complete for all teams
- [ ] Risk level identified and mitigation planned
- [ ] Estimate has medium+ confidence
- [ ] Dependencies and blockers documented
- [ ] PM and Tech Lead approve
```

## Analysis Framework

### Impact Analysis Questions

**Frontend:**
- New screens or modify existing?
- New components or reuse library?
- New entities in state management?
- API integration complexity?
- Cross-platform (web + mobile)?

**Backend:**
- New microservice or expand existing?
- Database schema changes?
- Migration needed?
- New external API dependencies?
- Performance concerns (scale, latency)?

**QA:**
- How many test scenarios?
- Can be automated?
- Regression scope?
- Special devices/browsers needed?

**Infrastructure:**
- New deployment pipeline?
- New monitoring/alerting?
- Third-party service setup?
- Compliance requirements (PCI, GDPR)?

### Risk Assessment Matrix

| Impact | Probability | Risk Level |
|--------|-------------|------------|
| High | High | Critical — escalate |
| High | Medium | High — mitigation mandatory |
| High | Low | Medium — monitor |
| Medium | High | High — mitigation mandatory |
| Medium | Medium | Medium — monitor |
| Medium | Low | Low — accept |
| Low | High | Medium — monitor |
| Low | Medium | Low — accept |
| Low | Low | Low — accept |

### Effort Estimation Guidelines

**Story Points to Days (rough):**
- 1 point = 0.5 day
- 2 points = 1 day
- 3 points = 1.5 days
- 5 points = 2.5 days
- 8 points = 4 days
- 13 points = 6.5 days

**Add buffer:**
- Low confidence: +50%
- Medium confidence: +30%
- High confidence: +15%

## Example: Transfer Money Feature

```markdown
# SCOPE-TRF — Transfer Money Between Wallets

## 1. Feature Summary
Users transfer money between their own wallets (e.g., savings → checking).
Reduces call center volume by 40% (currently users call to request transfers).

## 2. Impact Analysis

### Frontend
- [x] Web: 4 new screens (TRF-01 to TRF-04)
- [x] Mobile: same 4 screens
- [x] Shared: Transaction entity, AmountInput component (NEW)

### Backend
- [x] API: POST /wallets/transfer endpoint
- [x] Database: transactions table (add transfer_type column)
- [x] Services: TransactionService needs internal transfer logic

### QA
- [x] Test scenarios: 12 (happy path, insufficient balance, limits, etc.)
- [x] Automation: 8 scenarios (API + E2E)
- [x] Regression: full wallet suite (30 tests)

### Infrastructure
- [ ] Deployment: no change
- [x] Monitoring: add transfer_success_rate metric
- [ ] Third-party: none

### Other Teams
- [x] Design: 3 days (prototype reviewed)
- [ ] DevOps: 0 days
- [x] Security: review needed (transaction flow)

## 3. Dependencies

### Internal
- Wallet API v2 must be deployed first (Q3 roadmap)

### Blockers
- None identified

## 4. Risk Assessment

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Double-submit creates 2 transfers | High | Medium | Add idempotency key |
| Insufficient balance race condition | High | Low | Pessimistic locking |
| OTP timeout UX confusing | Medium | High | Spike OTP flow first |

**Risk Level:** Medium

## 5. Effort Estimate

| Team | Story Points | Days | Notes |
|------|--------------|------|-------|
| Design | 3 | 2 | Prototype done, need polish |
| Frontend | 13 | 8 | 4 screens + new component |
| Backend | 8 | 5 | Endpoint + migration |
| QA | 5 | 3 | 12 scenarios (8 automated) |
| **Total** | **29** | **18** | 2 sprints (with buffer: 2.5) |

**Confidence:** High (prototype validated with users)

## 6. Alternatives Considered

### Option A: Build full feature (recommended)
- Pros: Complete UX, no call center load
- Cons: 2.5 sprints
- Estimate: 18 days

### Option B: API-only (defer UI to v2)
- Pros: Backend ready for future mobile app
- Cons: Still requires call center, no user benefit
- Estimate: 5 days (backend only)

**Recommendation:** Option A — user benefit justifies effort

## 7. Success Metrics
- 70% of users complete transfer without calling support (target 80% by Q4)
- Transfer completion rate > 90%
- Average transfer time < 2 minutes

## 8. Out of Scope
- Transfer to other users (future: P2P feature)
- Scheduled recurring transfers (v2)
- Transfer limits per user role (use global limit for v1)

## 9. Next Steps
- [x] PM approved
- [x] Tech Lead approved estimate
- [ ] Schedule design kickoff (week of Nov 11)
- [ ] Create epic TRF in Jira

## 10. Open Questions
None — all resolved during impact analysis

## Gate G-1: Ready for Design ✅
- [x] Impact analysis complete
- [x] Risk medium, mitigation planned
- [x] Estimate high confidence
- [x] Dependencies clear
- [x] PM + Tech Lead approved
```

## Integration with Other Skills

After scoping approved:
1. Design: `/sdlc-design-draft TRF` (if Track B) or use existing design (Track A)
2. Spec: `/sdlc-page-spec TRF-01`
3. Continue normal flow

## Notes

- Scoping is **not detailed spec** — it's high-level feasibility check
- Estimate can be ±30% — refine during task breakdown
- Risk assessment is **point-in-time** — revisit if requirements change
- Open questions **must be resolved** before Gate G-1 approval
