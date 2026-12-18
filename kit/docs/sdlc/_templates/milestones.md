---
type: milestones
module: <module-slug>
module_code: <ABC>
status: draft          # draft | approved (G0)
approved_by:
approved_at:
updated: YYYY-MM-DD
---

# Milestones — <Module name>

## 1. Epics

| Epic ID | Epic | Mục tiêu người dùng |
|---------|------|---------------------|
| EP-ABC-01 | | |

## 2. Story map

Mỗi story là một vertical slice: có giá trị, demo được, size S hoặc M. Story size L thì phải tách nhỏ hơn.

| Story ID | Epic | User story | Screens | Rules | Layers | Priority | Size | Depends on | Status |
|----------|------|------------|---------|-------|--------|----------|------|------------|--------|
| ABC-US-01 | EP-ABC-01 | Là <persona>, tôi muốn <action> để <value> | SCR-ABC-01@1 | BR-ABC-01@1 | FE,BE | P1 | M | - | todo |

Screens và Rules ghi theo dạng `ID@rev`. Khi rev trong inventory cao hơn rev ghi ở đây, story bị coi là có thay đổi chưa xử lý.

Status: `todo` → `spec` → `plan` → `tasks` → `in-progress` → `verify` → `done`
Ngoài luồng chính còn có: `blocked` (đang vướng discrepancy), `on-hold` (đang chờ PM xử lý CR), `deprecated` (bị CR loại bỏ, giữ dòng để trace)

## 3. Milestones

### M1 — <tên> (MVP slice)

- Mục tiêu demo: <người dùng làm được gì khi xong M1>
- Stories: ABC-US-01, ...
- Exit criteria: tất cả story `done`, demo được trên <env>

### M2 — <tên>

- Mục tiêu demo:
- Stories:
- Exit criteria:

## 4. Coverage check

- Screen chưa gắn story: <list hoặc "none">
- Rule chưa gắn story: <list hoặc "none">
- Open blocking discrepancies: <list hoặc "none">

## 5. Deferred / out of scope

-

## 6. Change log

| Date | CR | Stories added / split / deprecated / re-scoped | Milestone impact |
|------|----|-----------------------------------------------|------------------|
