---
type: verify
story: <ABC-US-01>
spec_rev: 1            # verify luôn đối chiếu với đúng rev spec này
status: draft          # draft | pass | fail | approved (G3) | stale
approved_by:
approved_at:
updated: YYYY-MM-DD
---

# Verify — <ABC-US-01> <Tên story>

Do agent `sdlc-verifier` viết, agent này độc lập với agent implement. Mọi kết luận PASS phải có evidence: lệnh đã chạy, output, đường dẫn screenshot.

## 1. Build & test

| Layer | Build | Lint | Tests | Ghi chú |
|-------|-------|------|-------|---------|
| | ✅/❌ | ✅/❌ | x passed / y failed | |

## 2. Acceptance criteria

| AC | Method (test / manual / e2e) | Evidence | Result |
|----|------------------------------|----------|--------|
| AC-01 | | | PASS / FAIL |

## 3. Design conformance

| Screen | HTML ref | Screenshot | Lệch so với design | Severity (High/Med/Low) |
|--------|----------|------------|--------------------|-------------------------|
| | | | | |

## 4. UI states

| Screen | Loading | Empty | Error | No-permission |
|--------|---------|-------|-------|---------------|
| | | | | |

## 5. Non-functional

- Security (authz server-side, input validation):
- Accessibility:
- Performance:

## 6. Scope check

- Code có làm thứ ngoài spec không:
- File bị đụng ngoài plan:

## 7. Defects

| ID | Mô tả | Severity | Task fix | Status |
|----|-------|----------|----------|--------|
| | | | | |

## 8. Verdict

- Result: PASS / FAIL
- Cần PM / QA xem thủ công:
