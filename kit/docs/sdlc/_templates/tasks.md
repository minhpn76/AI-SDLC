---
type: tasks
story: <ABC-US-01>
plan_rev: 1            # rev của plan lúc sinh tasks; nếu khác plan.rev hiện tại thì tasks bị stale
status: draft          # draft | ready | in-progress | done | stale
updated: YYYY-MM-DD
---

# Tasks — <ABC-US-01> <Tên story>

Format mỗi dòng:

`- [ ] T001 [P] [BE] [AC-01] Mô tả ngắn → path/to/file`

- `[P]`: chạy song song được (không đụng chung file, không phụ thuộc task chưa xong)
- `[FE|BE|MOBILE|SHARED]`: layer, quyết định agent và lệnh build/test được dùng
- `[AC-xx]`: AC mà task phục vụ (task setup/infra có thể không có)
- Mỗi task nên xong trong một phiên AI, đụng tối đa khoảng 3–5 file

Khi xong một task: tick `[x]` và thêm evidence ở dòng dưới, ví dụ `  ↳ evidence: test X pass, commit abc123`.

## Phase 1 — Setup

- [ ] T001 [SHARED] Tạo branch `feat/<story-id>-<slug>`, kiểm tra build baseline từng layer

## Phase 2 — Contracts & foundation (chặn các phase sau)

- [ ] T002 [SHARED] Chốt contract trong `contracts/`, sinh type/client nếu stack hỗ trợ
- [ ] T003 [BE] Migration / data model

## Phase 3 — BE

- [ ] T010 [BE] [AC-01] Viết test cho rule ... (fail trước)
- [ ] T011 [BE] [AC-01] Implement endpoint ...

## Phase 4 — FE

- [ ] T020 [P] [FE] [AC-01] Component ... theo `SCR-ABC-01`, đủ các state
- [ ] T021 [FE] [AC-01] Nối API, xử lý loading / error

## Phase 5 — MOBILE

- [ ] T030 [P] [MOBILE] [AC-01] Screen ...

## Phase 6 — Integration & polish

- [ ] T040 [SHARED] E2E cho happy path + edge case chính
- [ ] T041 [SHARED] Accessibility + design conformance pass

## Dependencies

- Phase 2 → Phase 3, 4, 5
- Phase 3, 4, 5 có thể chạy song song khi contract đã chốt
- Phase 6 sau cùng

## Coverage

| AC | Tasks |
|----|-------|
| AC-01 | T010, T011, T020, T021 |
