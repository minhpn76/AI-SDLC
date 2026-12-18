---
type: plan
story: <ABC-US-01>
rev: 1
spec_rev: 1            # rev của spec lúc viết plan; nếu khác spec.rev hiện tại thì plan bị stale
status: draft          # draft | in-review | approved (G2) | stale
approved_by:
approved_at:
updated: YYYY-MM-DD
---

# Plan — <ABC-US-01> <Tên story>

Plan mô tả HOW: kiến trúc, contract, data, và cách test. Nội dung phải tuân thủ constitution và dùng đúng stack khai báo trong `constitution.md` §2.

## 1. Constitution check

| Principle | Tuân thủ? | Ghi chú / lý do ngoại lệ |
|-----------|-----------|--------------------------|
| Vertical slice | | |
| Contract-first | | |
| Test-first | | |
| UI states đủ | | |
| Security | | |

## 2. Technical context

| Layer | Stack (từ constitution) | Path / repo | Code hiện có liên quan |
|-------|-------------------------|-------------|------------------------|
| | | | |

## 3. Approach

Tóm tắt giải pháp trong 3–6 câu. Nêu các phương án đã cân nhắc và lý do chọn phương án này.

## 4. Data model

| Entity / table | Thay đổi | Fields | Migration? |
|----------------|----------|--------|------------|
| | new / alter / none | | |

## 5. API contracts

Contract chi tiết nằm trong `contracts/` (OpenAPI, JSON schema, GraphQL...). Bảng dưới là phần tóm tắt.

| Method | Endpoint | Request | Response | Errors | Auth |
|--------|----------|---------|----------|--------|------|
| | | | | | |

## 6. Per-layer design

### BE
- Modules / services:
- Validation & authz:

### FE
- Routes / pages:
- Components (map từ design):
- State management / data fetching:

### MOBILE
- Screens / navigation:
- Offline / caching:

## 7. AC → implementation mapping

| AC | Layer(s) | Cách đáp ứng | Test level (unit / integration / e2e) |
|----|----------|--------------|---------------------------------------|
| AC-01 | | | |

## 8. Test strategy

- Unit:
- Integration / contract test:
- E2E / UI:
- Design conformance: so sánh với HTML ref bằng screenshot / visual check

## 9. Risks & mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| | | |

## 10. Rollout

- Feature flag:
- Migration / backward compatibility:
- Rollback:
