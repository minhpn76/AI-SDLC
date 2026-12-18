---
type: inventory
module: <module-slug>
module_code: <ABC>
track: A               # A = design-led, B = generated from prototype
rev: 1                 # tăng mỗi khi một CR được áp dụng
status: draft
updated: YYYY-MM-DD
---

# Inventory — <Module name>

Inventory chỉ được tạo một lần bằng `/sdlc-ingest`. Từ đó về sau, mọi thay đổi phải đi qua `/sdlc-change`.
Item bị bỏ không xoá dòng, chỉ đổi `Status` thành `removed` để giữ traceability.

## 1. Source manifest

Hash dùng để phát hiện file đầu vào đã đổi so với lần ingest trước.

| File | sha256 (12 ký tự) | Version label | Ingested at | CR |
|------|-------------------|---------------|-------------|----|
| _inputs/fsd.md | | FSD v1.0 | | initial |
| _inputs/design/01-order-list.html | | Design v1 | | initial |

## 2. Screen inventory

Một dòng cho mỗi màn hình / modal / drawer quan trọng. `Rev` tăng khi màn hình có thay đổi ở mức behavioral hoặc structural.

| Screen ID | Rev | Status | Tên | HTML file | Mục đích | Component chính | Data fields hiển thị | Điều hướng tới |
|-----------|-----|--------|-----|-----------|----------|-----------------|----------------------|----------------|
| SCR-ABC-01 | 1 | active | | | | | | |

## 3. State coverage

✅ có trong design · ❌ thiếu · N/A không áp dụng. Mỗi ❌ phải có dòng tương ứng trong `discrepancies.md`.

| Screen ID | Default | Loading | Empty | Error | No-permission | Long / partial data | Mobile layout |
|-----------|---------|---------|-------|-------|---------------|---------------------|---------------|
| SCR-ABC-01 | | | | | | | |

## 4. Interactions

| ID | Screen | Trigger | Kết quả mong đợi | FSD ref |
|----|--------|---------|------------------|---------|
| INT-01 | | | | |

## 5. Business rules catalog

Trích từ FSD. Mỗi rule một dòng, giữ ý nguyên văn.

| Rule ID | Rev | Status | Mô tả | FSD section | Áp dụng cho screen |
|---------|-----|--------|-------|-------------|--------------------|
| BR-ABC-01 | 1 | active | | | |

## 6. Data entities

| Entity | Fields (từ design + FSD) | Nguồn |
|--------|--------------------------|-------|
| | | |

## 7. Traceability matrix

Cột Story được điền sau khi chạy `/sdlc-milestones`.

| Screen | Interactions | Business rules | Story |
|--------|--------------|----------------|-------|
| SCR-ABC-01 | | | |

Kiểm tra coverage:
- Screen không gắn rule nào: <list hoặc "none">
- Rule không gắn screen nào: <list hoặc "none">

## 8. Change history

| Inventory rev | Date | CR | Tóm tắt |
|---------------|------|----|---------|
| 1 | | initial | Ingest lần đầu |
