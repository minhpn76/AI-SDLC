# AI-SDLC Kit — Complete Usage Guide

## Overview

AI-SDLC Kit supports 3 product development tracks:

- **Track A:** Has FSD + Design HTML ready → fastest
- **Track B:** Only business requirements → generate prototype first
- **Track C:** Only HTML UI/UX → reverse engineer FSD first

All 3 tracks converge to common flow from **specify** step onward.

---

## Installation

### 1. Install to a New Repo

```bash
cd /path/to/AI-SDLC-v
./kit/install.sh /path/to/your-project
```

Script will copy:
- `.claude/skills/sdlc-*` — 7 core skills
- `.claude/commands/sdlc-*` — slash commands (if present in kit)
- `.claude/agents/sdlc-*` — specialized agents (if present)
- `docs/sdlc/_templates/` — templates for spec, plan, tasks...
- Add section to `CLAUDE.md` (if file exists)

### 2. Install for Polyrepo (FE/BE/Mobile in Different Repos)

Create `product-specs` repo as spec hub:

```bash
mkdir product-specs
cd product-specs
git init
/path/to/AI-SDLC-v/kit/install.sh .
```

Open Claude Code with multiple repos:

```bash
claude --add-dir ../web-app --add-dir ../api --add-dir ../mobile-app
```

### 3. Verify Installation

Open Claude Code in project, type `/` and check for skills:
- `/sdlc-design-draft`
- `/sdlc-page-spec`
- `/sdlc-break-tasks`
- `/sdlc-implement`
- `/sdlc-verify`
- `/sdlc-ship`
- `/sdlc-reverse-fsd`

---

## Track A: Has FSD + Design HTML Ready

**When to use:**
- Team has design system (Figma/Claude Design)
- FSD (Feature-Sliced Design) defined for codebase
- Design frozen and exported to HTML

### Flow

```
1. Prepare inputs
   docs/sdlc/modules/<module>/_inputs/
     fsd.md
     design/*.html

2. /sdlc-page-spec <ScreenID>
   → generates docs/specs/<MODULE>/SPEC-<ScreenID>.md

3. /sdlc-break-tasks <ScreenID>
   → generates task list

4. /sdlc-implement <ScreenID>
   → code per tasks

5. /sdlc-verify <ScreenID>
   → verify 5 layers

6. /sdlc-ship <ScreenID>
   → ship to production
```

### Example: Orders Module

**Step 1: Prepare**

```bash
mkdir -p docs/sdlc/modules/orders/_inputs/design
```

Create `docs/sdlc/modules/orders/_inputs/fsd.md`:

```markdown
# FSD: Orders Module

## Entities
- Order: { id, status, total, items[], customer, createdAt, paymentMethod }

## Features
- order-filters: FilterBar component, useOrderFilters hook
- order-status-badge: StatusBadge component

## Widgets
- OrderTable: table with sort, pagination
- OrderDetail: order detail view
```

Place design HTML files in `_inputs/design/`:
- `ORD-01-listing.html`
- `ORD-02-detail.html`

**Step 2: Specify First Screen**

```
You: /sdlc-page-spec ORD-01

Claude: [reads fsd.md + design/ORD-01-listing.html]
        Generates docs/specs/ORD/SPEC-ORD-01-order-listing.md:
        
        - Purpose: Admin views order list
        - Components: OrderTable widget, order-filters, order-status-badge
        - Data contract: GET /api/orders
        - States: loading, empty, error, with-data
        - AC-01: Display table with 8 columns
        - AC-02: Click header → sort
        - AC-03: StatusBadge matches design
        ...
        
        Gate Spec Approved: needs review before next step
```

**Step 3: Break into Tasks**

```
You: /sdlc-break-tasks ORD-01

Claude: [reads spec]
        Generates task list:
        
        TASK-ORD-01-01 [Shared] Contract types
        TASK-ORD-01-02 [BE] GET /orders endpoint
        TASK-ORD-01-03 [FE] OrderTable widget UI
        TASK-ORD-01-04 [FE] Sort and pagination
        TASK-ORD-01-05 [FE] States: loading/empty/error
        TASK-ORD-01-06 [Mobile] OrderList screen
        
        Dependencies: 02,03,06 depend on 01; 04,05 depend on 03
        Estimate: 01=XS, 02=S, 03=M, 04=S, 05=S, 06=M
```

**Step 4: Implement**

```
You: /sdlc-implement ORD-01

Claude: [reads tasks + spec]
        Working through dependency graph:
        
        [TASK-01] ✅ packages/contracts/orders/get-orders.ts
        [TASK-02] ✅ apps/api/orders.controller.ts
        [TASK-03] ✅ apps/web/widgets/OrderTable.tsx
        [TASK-04] ✅ add sort handler
        [TASK-05] ✅ add loading/empty/error states
        [TASK-06] ✅ apps/mobile/screens/OrderList.tsx
        
        Evidence:
        - AC-01 ✅ OrderTable.tsx:30-38 (8 columns)
        - AC-02 ✅ OrderTable.tsx:50 (sort)
        - AC-03 ✅ OrderTable.tsx:72 (StatusBadge)
        
        Open PR or run verify next?
```

**Step 5: Verify**

```
You: /sdlc-verify ORD-01

Claude: [independent verifier agent]
        Running 5 verification layers:
        
        Layer 1 Static: ✅ CI green
        Layer 2 Code review: ✅ matches spec
        Layer 3 Design QA: ✅ spacing/typography/colors match design
        Layer 4 Functional QA: ✅ test cases from ACs pass
        Layer 5 Fintech: ✅ checklist passes
        
        Gate Verified: pass, proceed to ship
```

**Step 6: Ship**

```
You: /sdlc-ship ORD-01

Claude: Pre-release checklist:
        ✅ Feature flag ENABLE_ORDERS created
        ✅ Dashboard + alerts ready
        ✅ Rollback plan: disable flag or revert commit
        
        Rollout:
        Web: staging → prod (flag OFF) → 5% → 25% → 100%
        Mobile: phased release over 7 days
        
        Monitor 48h, clean up flag when stable.
```

---

## Track B: Only Business Requirements

**When to use:**
- MVP, early-stage startup
- No concrete design yet
- Need quick prototype for PM approval

### Flow

```
1. /sdlc-design-draft <module> "<requirements>"
   → generates brief.md with [NEEDS CLARIFICATION]

2. Answer clarifications
   → brief.md becomes clear

3. /sdlc-design-draft <module> --prototype
   → generates HTML wireframe + fsd.md in _inputs/

4. PM reviews prototype
   → if OK, connect to Track A step 2
```

### Example: Payments Module

```
You: /sdlc-design-draft payments "Payment module for fintech app.
     Users view transaction history, filter by type (deposit/withdraw/transfer),
     view transaction details, download statement PDF."

Claude: Generates docs/sdlc/modules/payments/brief.md:
        
        Goals: view history, filter, details, download PDF
        Screens: PAY-01 list, PAY-02 detail, PAY-03 download modal
        
        [NEEDS CLARIFICATION]
        C-001: Users see their own transactions or team's?
        C-002: Real-time updates or refresh on re-entry?
        C-003: PDF format? Need CSV?
        C-004: Filter options sufficient?
        
You: C-001: only user's own transactions
     C-002: refresh on re-entry, no real-time
     C-003: PDF using company template, no CSV
     C-004: add payment method and status filters

Claude: ✅ Closed all clarifications, updated brief
        Brief is clear, proceed to prototype?

You: /sdlc-design-draft payments --prototype

Claude: Generated wireframe HTML:
        _inputs/design/PAY-01-list.html
        _inputs/design/PAY-02-detail.html
        _inputs/design/PAY-03-modal.html
        
        Also generated _inputs/fsd.md:
        - Entity Transaction
        - Features: transaction-filters, status-badge, statement-download
        - Widgets: TransactionList, TransactionDetail
        
        PM review at file://.../PAY-01-list.html
        If OK, run /sdlc-page-spec PAY-01
```

---

## Track C: Only HTML UI/UX

**When to use:**
- Designer sends HTML export from Figma/Webflow
- Static HTML, no FSD yet
- Need to reverse engineer structure

### Flow

```
1. Place HTML in _inputs/design/

2. /sdlc-reverse-fsd <module>
   → generates fsd.md with [ASSUMPTIONS]

3. PM resolves assumptions
   → edit fsd.md, delete ASSUMPTIONS section

4. Connect to Track A step 2
   /sdlc-page-spec <ScreenID>
```

### Example: Dashboard Module

```
You: [placed dashboard.html in _inputs/design/]
     /sdlc-reverse-fsd dashboard

Claude: [analyzes HTML structure]
        
        Detected:
        - Header with user dropdown
        - Sidebar menu with 5 items
        - 4 identical stat cards
        - 1 column chart (Chart.js)
        - 1 recent orders table with dummy pagination
        
        Generated _inputs/fsd.md:
        
        Entities: DashboardStats, RecentOrder
        Features: stat-card, revenue-chart
        Widgets: DashboardHeader, Sidebar, Overview, RecentOrdersTable
        
        [ASSUMPTIONS]
        A-001: Chart uses Chart.js or switch to Recharts?
        A-002: Stats have separate refresh button?
        A-003: Chart displays 6 or 12 months?
        A-004: Pagination server-side or client-side?
        A-005: Recent orders top 5 or 10?
        
        [G0-mini] PM review and resolve assumptions

You: A-001: Recharts
     A-002: Separate refresh button
     A-003: 6 months
     A-004: Server-side
     A-005: Top 5

Claude: ✅ Updated fsd.md with decisions
        ✅ Deleted ASSUMPTIONS section
        
        Proceed to specify: /sdlc-page-spec DSH-01
```

---

## Compare 3 Tracks

| Characteristic | Track A | Track B | Track C |
|----------------|---------|---------|---------|
| **Input** | FSD + HTML | Business brief | HTML (no FSD) |
| **First step** | `/sdlc-page-spec` | `/sdlc-design-draft` | `/sdlc-reverse-fsd` |
| **Intermediate output** | None needed | Prototype HTML + FSD | Reverse engineered FSD |
| **Assumptions** | Few | Many (clarifications) | Many (from static HTML) |
| **Time** | Fastest | Medium | Medium |
| **Best for** | Team with designer, design system | MVP, prototyping | Receiving HTML from external |

---

## When Design Changes Mid-Stream

**Scenario:** Design v2 adds "Shipping address" column to Orders table

```bash
# Replace with new design file in _inputs/
cp new-design/ORD-01-v2.html docs/sdlc/modules/orders/_inputs/design/ORD-01-listing.html

# Compare changes (if kit has /sdlc-change command)
/sdlc-change orders "Design v2: add Shipping column"

# Or manually:
# 1. Re-read new design
# 2. Update spec with new AC
# 3. Generate delta task
# 4. Implement delta task
```

**Rules:**
- **Cosmetic** changes (color, spacing) → no spec update needed
- **Behavioral** changes (add field, new logic) → update spec, go back through gate
- **Structural** changes (add screen, change flow) → create new story

---

## Hotfix Flow (Fast Track)

**When to use:** Production bug needs urgent fix

```
1. /sdlc-verify <bug> --classify
   → classify: code bug / missing spec / wrong design

2. If code bug:
   /sdlc-implement <task> --hotfix
   → fix code, skip spec update

3. /sdlc-verify <task> --expedited
   → run only critical layers (static, functional, fintech)
   → skip design QA

4. /sdlc-ship <task> --hotfix
   → deploy straight to production (no gradual rollout)
   → monitor 2 hours
```

**Example:**

```
You: Bug: currency displays without comma separator

Claude: [classify] Code bug in AmountInput component
        Root cause: missing Intl.NumberFormat
        Related AC: AC-02 from SPEC-TRF-02
        
        [implement --hotfix]
        ✅ Fix: AmountInput.tsx:25 add format
        ✅ Unit test: formatAmount(1000000) === '1,000,000'
        
        [verify --expedited]
        ✅ Layer 1 static: CI green
        ✅ Layer 4 functional: test case passes
        ✅ Layer 5 fintech: format correct ✅
        Skip layer 3 design QA (no layout impact)
        
        [ship --hotfix]
        Merge → deploy prod → monitor 2h → OK
        Update changelog: SPEC-TRF-02 v1.0.1
```

---

## Tips & Best Practices

### 1. When to Use Which Skill

| Situation | Skill |
|-----------|-------|
| Start new feature, have design | `/sdlc-page-spec` |
| Start new feature, no design | `/sdlc-design-draft` |
| Have HTML but no FSD | `/sdlc-reverse-fsd` |
| Spec done, need tasks | `/sdlc-break-tasks` |
| Tasks ready, need code | `/sdlc-implement` |
| Code done, need verification | `/sdlc-verify` |
| Verified, need to ship | `/sdlc-ship` |

### 2. Gate Approval

Each skill has a gate requiring approval:

- **Design Ready** (after `/sdlc-design-draft`): PO + Tech Lead
- **Spec Approved** (after `/sdlc-page-spec`): PO + Designer + Dev
- **Ready for Dev** (after `/sdlc-break-tasks`): Tech Lead
- **Definition of Done** (after `/sdlc-implement`): CI + Reviewer
- **Verified** (after `/sdlc-verify`): QA + PM
- **Shipped** (after `/sdlc-ship`): FE Lead monitors metrics

### 3. Traceability

Everything must be traceable:

```
Screen ID (TRF-01)
  → SPEC-TRF-01.md
    → AC-01, AC-02, AC-03
      → TASK-TRF-01-01, TASK-TRF-01-02
        → PR #123
          → Test case TC-TRF-01-01a
```

### 4. When Spec and Code Conflict

**Principle:** Fix at source before cascading down

- Code doesn't match spec → fix code
- Spec doesn't match design → fix spec, go back through gate
- Design doesn't match PRD → fix design, change request

### 5. Fintech Checklist

Always run for money-related features:

- [ ] Currency formatted correctly per locale
- [ ] Block double submit
- [ ] Timeout/retry doesn't create duplicate transactions
- [ ] Session expiry handled correctly
- [ ] Sensitive data masked on UI and not logged
- [ ] Pending/failed status displays per spec
- [ ] Accessibility: labels, focus, contrast

---

## Troubleshooting

### Skill Not Auto-Invoked

**Cause:** Claude hasn't loaded skill yet

**Solution:**
```bash
# Check skills copied correctly
ls -la .claude/skills/

# Restart Claude Code session
# or call explicitly: /sdlc-page-spec instead of waiting for auto
```

### Gate Blocked

**Cause:** Previous artifact not approved

**Solution:**
```bash
# Check status
cat docs/specs/<MODULE>/SPEC-<ID>.md | grep "Status:"

# If Status: Draft → needs approval
# Edit file, change to Status: Approved
```

### Task Too Large (> 1 day)

**Solution:**
```
You: This task estimated M, seems > 1 day. Split smaller.

Claude: [re-splits]
        TASK-01: Component static UI (S)
        TASK-02: Validation logic (XS)
        TASK-03: API integration (S)
```

### Code Doesn't Match AC

**Solution:**
```
You: /sdlc-verify <ID>

Claude: ❌ AC-03 fails: StatusBadge pending should be yellow, showing orange
        
        Route back to: Phase 4 Implement
        Reopen TASK-<ID>-03, fix StatusBadge.tsx:15
```

---

## FAQ

**Q: Must go through all 6 steps?**

A: No. Depends on scope:
- Small feature (1-2 screens): skip `/sdlc-design-draft`, write spec manually
- Hotfix: only implement → verify expedited → ship
- Prototype: stop at design-draft, no implement needed

**Q: Can Track A/B/C be combined?**

A: Yes. Example:
- Screens 1,2 use Track A (have design)
- Screen 3 uses Track B (design not ready, prototype first)
- Screen 4 receives HTML from agency (Track C)

**Q: Can skills run without Claude Code?**

A: Yes, but manual:
- Copy `SKILL.md` content to prompt
- Run each step per skill instructions
- Output still goes to correct template files

**Q: Overkill for solo developer?**

A: Depends:
- Solo + fast MVP: use Track B, skip gate approval
- Solo + fintech/critical: use full process for self-review
- Team > 2 people: gates mandatory for sync

**Q: Is FSD mandatory?**

A: No. If project doesn't use FSD:
- Track A: replace `fsd.md` with `structure.md` (component tree)
- Track B/C: skills still generate `fsd.md` but treat as component inventory

---

## Reference Documentation

- [README.md](README.md) — kit overview
- [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) — SDLC coverage verification
- [Template specs](kit/docs/sdlc/_templates/) — templates for spec, plan, tasks
- [Install script](kit/install.sh) — installation guide
- **Skills (Core 7):**
  - [sdlc-design-draft](kit/.claude/skills/sdlc-design-draft/SKILL.md)
  - [sdlc-page-spec](kit/.claude/skills/sdlc-page-spec/SKILL.md)
  - [sdlc-break-tasks](kit/.claude/skills/sdlc-break-tasks/SKILL.md)
  - [sdlc-implement](kit/.claude/skills/sdlc-implement/SKILL.md)
  - [sdlc-verify](kit/.claude/skills/sdlc-verify/SKILL.md)
  - [sdlc-ship](kit/.claude/skills/sdlc-ship/SKILL.md)
  - [sdlc-reverse-fsd](kit/.claude/skills/sdlc-reverse-fsd/SKILL.md)
- **Skills (New in v1.1):**
  - [sdlc-scoping](kit/.claude/skills/sdlc-scoping/SKILL.md) — Phase 0 Planning
  - [sdlc-api-contract](kit/.claude/skills/sdlc-api-contract/SKILL.md) — API design
  - [sdlc-security-review](kit/.claude/skills/sdlc-security-review/SKILL.md) — Security gate
  - [sdlc-hotfix](kit/.claude/skills/sdlc-hotfix/SKILL.md) — Maintenance

---

## New in v1.1: Advanced Workflows

### Phase 0: Feature Scoping

**Use `/sdlc-scoping` before starting any feature to assess impact and risk.**

#### Example: Scoping Transfer Feature

```
You: /sdlc-scoping transfer "Users transfer money between their own wallets"

Claude: Analyzing impact across all teams...
        
        Generated docs/sdlc/scoping/SCOPE-TRF-20261104.md:
        
        ## Impact Analysis
        
        ### Frontend
        - [x] Web: 4 screens (list, form, confirm, result)
        - [x] Mobile: same 4 screens
        - [x] Shared: AmountInput component (NEW), Transaction entity
        
        ### Backend
        - [x] API: POST /wallets/transfer endpoint
        - [x] Database: add transfer_type column to transactions
        - [x] Services: TransactionService update
        
        ### QA
        - [x] Test scenarios: 12 (happy + edge cases)
        - [x] Automation: 8 E2E tests
        - [x] Regression: full wallet suite (30 tests)
        
        ### Security
        - [x] Security review: REQUIRED (High risk - money transfer)
        
        ## Risk Assessment
        
        | Risk | Impact | Probability | Mitigation |
        |------|--------|-------------|------------|
        | Double-submit | High | Medium | Idempotency key |
        | Race condition | High | Low | Pessimistic locking |
        | OTP timeout UX | Medium | High | Spike OTP flow |
        
        Risk Level: Medium
        
        ## Effort Estimate
        
        | Team | Story Points | Days |
        |------|--------------|------|
        | Design | 3 | 2 |
        | Frontend | 13 | 8 |
        | Backend | 8 | 5 |
        | QA | 5 | 3 |
        | **Total** | **29** | **18** |
        
        Confidence: High
        Timeline: 2-2.5 sprints
        
        ## Gate G-1: Ready for Design ✅
        
        [PM approves] → Proceed to design phase
```

**When to skip:** Small changes (<3 days), bug fixes (use hotfix instead)

---

### API Contract-First Development

**Use `/sdlc-api-contract` to freeze API before FE/BE implementation begins.**

#### Example: Transfer API Contract

```
You: /sdlc-api-contract POST /wallets/transfer

Claude: Generating contract from SPEC-TRF-02...
        
        Created docs/sdlc/contracts/TRF/POST-wallets-transfer.md:
        
        ## Request Schema
        
        ```typescript
        interface TransferRequest {
          sourceWalletId: string;
          targetWalletId: string;
          amount: number;           // Positive integer, cents
          currency: 'VND' | 'USD';
          idempotencyKey: string;   // Client-generated UUID
        }
        ```
        
        ## Response (200 OK)
        
        ```json
        {
          "transactionId": "TXN-20261104-001234",
          "status": "completed",
          "amount": 1000000,
          "fee": 0,
          "sourceBalance": 5000000,
          "timestamp": "2026-11-04T10:30:00Z"
        }
        ```
        
        ## Error Codes
        
        - `INSUFFICIENT_BALANCE` (403)
        - `WALLET_NOT_FOUND` (404)
        - `DUPLICATE_REQUEST` (409)
        - `RATE_LIMIT_EXCEEDED` (429)
        
        ## Mock Server Generated
        
        ```bash
        npm run mock-server
        # FE uses http://localhost:3001/mock/v1/wallets/transfer
        ```
        
        ## Contract Tests Generated
        
        - FE test: verify request format
        - BE test: verify response format
        
        **Contract Status: Frozen** ❄️
        FE and BE can now work in parallel.

You: [FE implements against mock]
     [BE implements against contract tests]
     
     # Later, both ready:
     /sdlc-verify TRF-02
     
Claude: Running contract tests...
        ✅ FE sends correct request format
        ✅ BE returns correct response format
        ✅ Both sides match frozen contract
```

**Benefits:**
- FE/BE work in parallel (save 40% time)
- No "waiting for API" blockers
- Contract tests catch mismatches early

---

### Security Review Gate

**Use `/sdlc-security-review` for features involving money, auth, or PII.**

#### Example: Transfer Security Review

```
You: /sdlc-verify TRF-02
     # After verify passes:
     /sdlc-security-review TRF-02

Claude: [Risk classification]
        Feature: Transfer money between wallets
        Risk Level: **Critical** (financial transaction)
        
        Running security review...
        
        ## Security Checklist ✅
        
        ### All Features (Low Risk)
        - [x] Input validation: amount > 0, wallets exist
        - [x] Output encoding: JSON-encoded responses
        - [x] Error messages: generic, no stack traces
        - [x] Logging: no sensitive data (wallet IDs hashed)
        - [x] HTTPS only: enforced
        - [x] CORS: whitelist only
        
        ### Medium Risk
        - [x] Authentication: JWT validated every request
        - [x] Authorization: user owns both wallets
        - [x] Rate limiting: 10 transfers/min
        - [x] CSRF protection: double-submit cookie
        
        ### High Risk
        - [x] Re-authentication: required for > $1000
        - [x] Idempotency: key prevents duplicates
        - [x] Audit logging: user ID, IP, timestamp
        - [x] Data encryption: AES-256 at rest
        - [x] SQL injection: parameterized queries
        
        ### Critical Risk (Fintech)
        - [x] Fraud detection: alert if > $10k/hour
        - [x] Transaction limits: $50k daily
        - [x] Two-factor auth: required > $5k
        - [x] Rollback: admin can reverse
        - [ ] Penetration test: scheduled Dec 2026
        
        ## Threat Model (STRIDE) ✅
        
        - **Spoofing:** JWT + refresh token rotation
        - **Tampering:** HTTPS + request signing
        - **Repudiation:** Audit logs with signature
        - **Info Disclosure:** Encryption + access control
        - **Denial of Service:** Rate limiting + WAF
        - **Privilege Escalation:** Separate admin auth
        
        All threats mitigated to acceptable level.
        
        ## Security Testing ✅
        
        - OWASP ZAP scan: 0 high/critical findings
        - Manual tests: SQL injection, XSS, CSRF all pass
        
        ## Findings
        
        ### High: Missing 2FA for high-value
        **Status:** Fixed (added 2FA for > $5k)
        
        ## Gate Decision: ✅ APPROVED
        
        Conditions:
        - All Critical/High findings resolved
        - Pen test scheduled (not blocking v1)
        
        Proceed to ship.
```

**When to skip:** Low risk features (read-only, public content)

---

### Production Hotfix

**Use `/sdlc-hotfix` when production bug needs urgent fix.**

#### Example: Currency Format Bug

```
You: Bug report: Amount displays "1000000" without comma separator

Claude: /sdlc-hotfix classify

        [Bug classification]
        
        Reading SPEC-TRF-02 AC-02: "Amount displays with thousand separator"
        Checking code: AmountInput.tsx:25 missing Intl.NumberFormat
        
        **Classification:** Code bug (code doesn't implement AC)
        
        **Root Cause:** AmountInput component missing format logic
        **Related:** SPEC-TRF-02, AC-02
        **Severity:** High (affects 1000+ users, unprofessional)
        
        Proceed with hotfix? (y/n)

You: y

Claude: /sdlc-hotfix implement
        
        ## Fast-Track Implementation
        
        Fix: AmountInput.tsx:25
        ```tsx
        // Before
        <input value={amount} />
        
        // After
        <input value={new Intl.NumberFormat('vi-VN').format(amount)} />
        ```
        
        Unit test added:
        ```typescript
        expect(formatAmount(1000000)).toBe('1,000,000')
        ```
        
        ## Expedited Verification
        
        ✅ Layer 1: CI green
        ❌ Layer 3: Skip (no layout change)
        ✅ Layer 4: Test case passes (1M → "1,000,000")
        ✅ Layer 5: Fintech checklist — currency format ✅
        
        ## Ship Hotfix
        
        Deployed to prod: 2026-11-04 14:30
        Monitor 2 hours...
        ✅ No errors, fix confirmed
        
        ## Post-Fix Actions
        
        - [x] Added regression test
        - [x] Updated SPEC-TRF-02 AC-02 with example
        - [x] Changelog: v1.0.1 — Fix currency format
        
        Hotfix complete. Time: 2 hours (normal: 2 days)
```

**Comparison:**

| Aspect | Normal Flow | Hotfix |
|--------|-------------|--------|
| Time | 2-3 days | 2-4 hours |
| Verification | 5 layers | 2-3 layers |
| Rollout | 5% → 100% | Direct 100% |
| Spec update | Before code | After code |

---

## Full Workflow Example with New Skills

Here's a complete feature from scoping to hotfix:

```
# Phase 0: Scoping
/sdlc-scoping transfer
→ 18 days, Medium risk, Security review needed
→ [G-1] Approved

# Phase 1: Design (Track A)
[Place FSD + HTML in _inputs/]

# Phase 2: Requirements
/sdlc-api-contract POST /wallets/transfer
→ Contract frozen, mock server running
/sdlc-page-spec TRF-02
→ [G1] Spec Approved

# Phase 3: Tasks
/sdlc-break-tasks TRF-02
→ 6 tasks (FE/BE parallel)

# Phase 4: Implementation
/sdlc-implement TRF-02
→ Code complete, PR opened

# Phase 5: Testing
/sdlc-verify TRF-02
→ 5 layers pass
/sdlc-security-review TRF-02
→ [G3] Security Approved

# Phase 6: Deployment
/sdlc-ship TRF-02
→ Rolled out 5% → 100%

# Phase 7: Maintenance (if bug)
/sdlc-hotfix classify <bug>
→ Fast-track fix in 2 hours
```

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md). Current version: see [VERSION](VERSION).
