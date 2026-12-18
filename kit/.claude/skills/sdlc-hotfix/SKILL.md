---
name: sdlc-hotfix
description: Use when production bug needs urgent fix. Classifies bug source (code/spec/design), provides fast-track workflow, and ensures proper routing without breaking quality gates.
---

# Hotfix (Maintenance Fast-Track)

Fast-track workflow for production bugs requiring urgent fix.

## When to Use

- Production bug reported
- User-facing issue affecting customers
- Critical bug blocking feature
- On-call escalation

## Flow

```
1. /sdlc-hotfix classify <bug-description>
   → Classification: code bug | spec gap | design issue

2. If code bug:
   /sdlc-hotfix implement <bug-id>
   → Fast-track code fix

3. /sdlc-hotfix verify <bug-id>
   → Expedited verification (critical layers only)

4. /sdlc-hotfix ship <bug-id>
   → Deploy to production (no gradual rollout)
```

## Classification

### Bug Classification Matrix

| Symptom | Root Cause | Route To | Fix Approach |
|---------|------------|----------|--------------|
| Code doesn't match AC | Code bug | Phase 4 Implement | Fast-track code fix |
| AC doesn't cover case | Spec gap | Phase 2 Spec | Update spec → delta task |
| Flow confuses users | Design issue | Phase 1 Design | Change request → new story |
| Wrong data format | API contract | Backend team | Escalate + workaround |

### Classification Process

1. Read bug report
2. Find related spec (if exists)
3. Check if AC covers this case
4. If yes → code bug
5. If no → check if design shows this case
6. If yes in design, not in spec → spec gap
7. If no in design → design issue

## Hotfix Implementation

### For Code Bugs (Fast-Track)

**Template:**

```markdown
# HOTFIX-<ID> — <Bug Title>
Related: SPEC-<ID>, AC-<number> (if exists)
Severity: Critical | High | Medium
Production Impact: <users affected, revenue impact>

## Root Cause
Code at <file:line> does not implement AC-<number> correctly.
Expected: <what AC says>
Actual: <what code does>

## Fix
Change <file:line> from:
```<language>
<old code>
```

To:
```<language>
<new code>
```

## Evidence
- Unit test: <test name> now passes
- Manual test: <scenario> reproduced then fixed
- Regression: <existing tests> still pass

## Rollback Plan
Revert commit <hash> or deploy previous release <version>

## Post-Fix Actions
- [ ] Update spec if AC was ambiguous
- [ ] Add regression test
- [ ] Update changelog: SPEC-<ID> v<version>
```

### Expedited Verification

Skip these layers:
- ❌ Layer 3 Design QA (unless UI change)
- ❌ Full regression suite (run affected tests only)

Keep these layers:
- ✅ Layer 1 Static: lint, typecheck, unit tests
- ✅ Layer 4 Functional: test case for this bug
- ✅ Layer 5 Fintech (if money/transaction related)

### Hotfix Ship

**No gradual rollout** — deploy directly to 100% after:
- CI green
- Staging tested
- Rollback plan verified

**Monitor 2 hours** after deploy:
- Error rate
- Related metrics
- User reports

## For Spec Gaps

If bug is "spec doesn't cover this case":

1. **Immediate workaround:**
   - Add defensive code
   - Log case for analysis
   - Deploy as hotfix

2. **Proper fix (within 1 sprint):**
   - Update spec with new AC
   - Create delta task
   - Implement properly
   - Remove workaround

## For Design Issues

If bug is "design flow confuses users":

1. **Immediate mitigation:**
   - Add tooltip/warning
   - Update help text
   - Deploy as hotfix

2. **Proper fix (next sprint):**
   - Change request
   - Update design
   - New story for redesign

## Example: Currency Format Bug

```markdown
# HOTFIX-001 — Amount displays without comma separator

Related: SPEC-TRF-02, AC-02
Severity: High
Production Impact: 1000+ users affected, looks unprofessional

## Root Cause
AmountInput component at src/components/AmountInput.tsx:25 
missing Intl.NumberFormat.

Expected (AC-02): "Amount displays with thousand separator per locale"
Actual: Displays "1000000" instead of "1,000,000"

## Fix
Change AmountInput.tsx:25 from:
```tsx
<input value={amount} />
```

To:
```tsx
<input value={new Intl.NumberFormat('vi-VN').format(amount)} />
```

## Evidence
- Unit test: formatAmount(1000000) === '1,000,000' ✅
- Manual test: Transfer 1M VND → displays "1,000,000 VND" ✅
- Regression: existing amount tests still pass ✅

## Verification (Expedited)
✅ Layer 1: CI green
❌ Layer 3: Skip (no layout change)
✅ Layer 4: Test case HOTFIX-001-format passes
✅ Layer 5: Fintech checklist — currency format ✅

## Ship
- Deployed to prod at 2026-11-04 14:30
- Monitoring 2h → no errors
- Updated changelog: SPEC-TRF-02 v1.0.1

## Post-Fix
- [x] Added regression test: test/amount-input.test.ts
- [x] Updated spec AC-02: added explicit example "1,000,000"
```

## Hotfix vs Normal Flow

| Aspect | Normal Flow | Hotfix Flow |
|--------|-------------|-------------|
| Gate approval | All gates | Only critical |
| Verification | 5 layers | 2-3 layers |
| Rollout | Gradual (5% → 100%) | Direct to 100% |
| Spec update | Before code | After code (if needed) |
| Time | Days to weeks | Hours to 1 day |

## When NOT to Use Hotfix

Don't use hotfix for:
- Non-critical bugs (can wait for sprint)
- New features (never hotfix a feature)
- Refactoring (technical debt)
- "While we're at it" changes (scope creep)

Use normal flow instead.

## Classification Examples

### Example 1: Button Doesn't Disable

**Symptom:** "Transfer button stays enabled even when amount invalid"

**Analysis:**
- Read SPEC-TRF-02 AC-03: "Button disabled when validation fails"
- Check code: no validation logic found
- **Classification:** Code bug (code doesn't implement AC)

**Action:** Fast-track code fix

---

### Example 2: Negative Amount Accepted

**Symptom:** "User entered -1000, transfer succeeded"

**Analysis:**
- Read SPEC-TRF-02 AC-02: "Amount must be > 0"
- AC exists but code doesn't check
- **Classification:** Code bug

**Action:** Fast-track code fix + add unit test

---

### Example 3: Confusing Error Message

**Symptom:** "Error 'Invalid wallet' doesn't help user"

**Analysis:**
- Read SPEC-TRF-02 §4: Error key is `transfer.target.invalid`
- Check i18n: "Invalid wallet" (matches spec)
- Design doesn't show helpful message
- **Classification:** Design issue (UX problem)

**Action:** 
1. Hotfix: Change i18n to "Wallet not found. Please check wallet ID."
2. Proper fix: Change request → redesign error states

---

### Example 4: Missing OTP Timeout

**Symptom:** "OTP screen stuck forever if user doesn't enter code"

**Analysis:**
- Read SPEC-TRF-03: no mention of timeout
- Design shows OTP screen but no timeout state
- **Classification:** Spec gap

**Action:**
1. Hotfix: Add 5-minute timeout with default message
2. Proper fix: Update spec with timeout AC → implement properly

---

## Hotfix Checklist

### Before Fix
- [ ] Classification complete (code/spec/design)
- [ ] Root cause identified (file:line)
- [ ] Related spec/AC found (if exists)
- [ ] Severity and impact assessed

### During Fix
- [ ] Smallest possible change
- [ ] Unit test added/updated
- [ ] Manual test performed
- [ ] Existing tests still pass

### After Fix
- [ ] Deployed to production
- [ ] Monitored 2 hours
- [ ] Spec/changelog updated
- [ ] Regression test added
- [ ] Post-mortem if critical

## Integration with Normal Skills

After hotfix deployed:
1. If spec gap: `/sdlc-page-spec <ID>` (update spec)
2. If design issue: `/sdlc-design-draft <feature>` (change request)
3. Create delta task for proper fix
4. Run through normal gates

## Monitoring After Hotfix

Watch these for 2 hours:
- Error rate (should not increase)
- Related feature metrics (should improve)
- User reports (should decrease)
- Rollback triggers (define before deploy)

If any trigger fires → rollback immediately.
