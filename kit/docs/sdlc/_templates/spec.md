---
type: spec
story: <ABC-US-01>
module: <module-slug>
milestone: M1
layers: [FE, BE]       # FE | BE | MOBILE | SHARED
rev: 1                 # tăng khi sửa nội dung sau khi đã approved; status quay về in-review
status: draft          # draft | in-review | approved (G1) | stale
approved_by:
approved_at:
updated: YYYY-MM-DD
trace:                 # item@rev mà spec này được viết dựa trên; dùng để phát hiện stale
  - SCR-ABC-01@1
  - BR-ABC-01@1
---

# Spec — <ABC-US-01> <Tên story>

Spec mô tả WHAT và WHY. Không ghi framework, library hay cấu trúc code ở đây; phần đó thuộc về `plan.md`.

## 1. User story

Là <persona>, tôi muốn <action> để <value>.

## 2. Context

- Thuộc epic / milestone:
- Phụ thuộc story:
- Inputs: SCR-.., BR-.., FSD §.. (hoặc brief CAP-..)

## 3. Scope

In scope:
-

Out of scope (ghi rõ để tránh scope creep):
-

## 4. Screens & UI states

| Screen | HTML ref | States phải có | Ghi chú |
|--------|----------|----------------|---------|
| SCR-ABC-01 | `_inputs/design/xxx.html` | default, loading, empty, error, no-permission | |

## 5. Functional requirements

| ID | Requirement | Rule ref |
|----|-------------|----------|
| FR-01 | Hệ thống PHẢI ... | BR-ABC-01 |

## 6. Acceptance criteria

Mỗi AC phải test được. Dùng định dạng Given / When / Then.

AC-01: <tiêu đề>
- Given ...
- When ...
- Then ...

AC-02: <tiêu đề>
- Given ...
- When ...
- Then ...

## 7. Edge cases & errors

| Case | Hành vi mong đợi |
|------|------------------|
| Mất mạng / timeout | |
| Không có quyền | |
| Dữ liệu rỗng | |
| Dữ liệu rất dài / rất nhiều | |

## 8. Data (logical)

Khai báo field và ý nghĩa nghiệp vụ, chưa đi vào schema DB.

| Field | Ý nghĩa | Bắt buộc | Format / ràng buộc |
|-------|---------|----------|--------------------|
| | | | |

## 9. Non-functional

- Performance:
- Security / permission:
- Accessibility:
- Analytics / logging:

## 10. Open questions

Spec không được qua G1 khi vẫn còn `[NEEDS CLARIFICATION]`.

-

## 11. Follow-ups (ngoài scope, ghi lại để làm sau)

-

## 12. Revision history

| Rev | Date | CR | Thay đổi | AC bị ảnh hưởng |
|-----|------|----|----------|-----------------|
| 1 | | initial | | |
