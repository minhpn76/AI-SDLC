---
type: change-request
id: CR-<NNN>
module: <module-slug>
status: draft          # draft | approved | applied | rejected
inventory_rev_from: <n>
inventory_rev_to: <n+1>
approved_by:
approved_at:
updated: YYYY-MM-DD
---

# CR-<NNN> — <Tóm tắt thay đổi>

## 1. Trigger

- Nguồn thay đổi: design / FSD / brief / quyết định của PM
- Lý do (do PM ghi):

## 2. Input diff

| File | Trạng thái | Hash cũ → mới | Version label |
|------|------------|---------------|---------------|
| | added / modified / removed | | |

## 3. Inventory diff

Mỗi dòng là một item bị đổi. `Rev` là số rev mới sau khi áp CR.

| Item | Change | Rev | Chi tiết (trước → sau) |
|------|--------|-----|------------------------|
| SCR-ABC-01 | modified | 1 → 2 | Thêm cột "Kênh bán", bỏ filter "Kho" |
| BR-ABC-04 | added | 1 | |
| SCR-ABC-05 | removed | - | |

Phân loại mức độ của từng thay đổi:
- `cosmetic`: chỉ đổi màu, spacing, copy, không đụng tới AC → không làm stale spec
- `behavioral`: đổi field, state, interaction, rule → spec bị stale
- `structural`: thêm, bỏ hoặc tách màn hình hay flow → có thể phải thêm, bỏ, tách story

## 4. Impact analysis

| Story | Status hiện tại | Item bị ảnh hưởng | Mức độ | Artifact bị stale | Đề xuất |
|-------|-----------------|-------------------|--------|-------------------|---------|
| ABC-US-01 | in-progress | SCR-ABC-01@2 | behavioral | spec, plan, tasks | Tạm dừng, cập nhật spec → G1 lại |

Cách xử lý theo trạng thái của story:
- `todo`: chỉ cập nhật refs, không cần duyệt lại gì
- `spec` / `plan` / `tasks`: các artifact bị ảnh hưởng chuyển sang `stale` và phải qua lại gate tương ứng
- `in-progress`: dừng implement, PM chọn một trong hai: (a) cập nhật spec rồi làm tiếp, hoặc (b) làm xong theo spec cũ, phần thay đổi tách thành story mới
- `verify` / `done`: không sửa ngược lại lịch sử, tạo story mới dạng delta (ví dụ `ABC-US-01-CR003`)

## 5. Story map changes

| Action | Story | Chi tiết |
|--------|-------|----------|
| add | | |
| split | | |
| deprecate | | |
| re-scope | | |

## 6. Milestone impact

| Milestone | Thay đổi | Ảnh hưởng tiến độ |
|-----------|----------|-------------------|
| | | |

## 7. New discrepancies

- D-xx: ...

## 8. Decision

- PM quyết định:
- Story PM chọn phương án (a) hoặc (b):

## 9. Apply log

Phần này do `/sdlc-change --apply` điền.

| Artifact | Thay đổi đã áp | rev |
|----------|----------------|-----|
