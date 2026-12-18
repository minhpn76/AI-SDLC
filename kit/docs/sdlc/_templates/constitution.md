---
type: constitution
version: 1.0.0
status: draft          # draft | approved
updated: YYYY-MM-DD
---

# Constitution — <Product name>

Luật chơi chung cho mọi module, mọi story, mọi agent. Mọi command `/sdlc-*` đọc file này trước tiên.
Sửa đổi phải tăng `version` và ghi vào Amendments log.

## 1. Product

- Name: <product>
- Artifact language: Vietnamese        # ngôn ngữ viết spec/plan/tasks/verify
- Repo mode: monorepo | polyrepo       # polyrepo: kit nằm ở repo spec-hub, code ở repo khác

## 2. Layers

Xoá các dòng không dùng. `Path` là thư mục (monorepo) hoặc đường dẫn repo (polyrepo, chạy `claude --add-dir <path>`).

| Layer  | Tech stack | Path / repo | Build | Test | Lint | Run local |
|--------|------------|-------------|-------|------|------|-----------|
| FE     |            |             |       |      |      |           |
| BE     |            |             |       |      |      |           |
| MOBILE |            |             |       |      |      |           |
| SHARED |            |             |       |      |      |           |

## 3. Source of truth

| Concern | Source of truth |
|---------|-----------------|
| UI/UX: layout, component, state, interaction | Design HTML trong `modules/<m>/_inputs/design/` |
| Business rule, validation, permission, data | FSD (Track A) hoặc `brief.md` đã clarify (Track B) |
| API contract | `stories/<id>/contracts/` sau khi plan được duyệt (G2) |
| Scope của 1 story | `spec.md` đã duyệt (G1) |

Khi hai nguồn mâu thuẫn: ghi vào `discrepancies.md`, PM quyết. AI không được tự chọn.

## 4. Principles (non-negotiable)

1. Vertical slice: mỗi milestone demo được end-to-end, không chia "xong FE rồi mới BE".
2. Contract-first: BE, FE, Mobile cùng code theo contract đã duyệt; đổi contract phải quay lại G2.
3. Test-first cho business rule: mỗi AC có test trước hoặc cùng lúc với code.
4. Mọi màn hình xử lý đủ state: loading, empty, error, no-permission, partial/long data.
5. Không scope creep: thứ gì không có trong spec thì ghi vào "Follow-ups", không làm.
6. Security: validate input ở server, authz kiểm tra phía server, không hardcode secret.
7. Accessibility: label cho control, contrast đủ, điều hướng được bằng bàn phím / screen reader.
<!-- Thêm nguyên tắc riêng của dự án ở đây -->

## 5. Definition of Done

Task:
- Build + lint pass ở layer liên quan
- Test cho AC liên quan pass
- Không để TODO thiếu ticket; checkbox trong `tasks.md` được tick kèm evidence

Story:
- Toàn bộ AC có kết quả PASS trong `verify.md`
- Design conformance không còn lỗi mức High
- G3 được duyệt

## 6. Conventions

- Module code: 3 chữ in hoa (ORD = orders). Story: `ORD-US-01`. Screen: `SCR-ORD-01`. Rule: `BR-ORD-01`. Task: `T001`.
- Branch: `feat/<story-id>-<slug>`. Commit: `<story-id>: <message>`.
- Convention code theo từng layer: xem CLAUDE.md / docs của từng repo.

## 7. Gates

| Gate | Artifact | Approver | Mở khoá |
|------|----------|----------|---------|
| G0 | `milestones.md` | PM | `/sdlc-specify` |
| G1 | `spec.md` | PM | `/sdlc-plan` |
| G2 | `plan.md` + `contracts/` | Tech Lead | `/sdlc-tasks`, `/sdlc-implement` |
| G3 | `verify.md` | PM / QA | Story Done |

Duyệt bằng `/sdlc-approve <path>`.

## Amendments log

| Version | Date | Change | By |
|---------|------|--------|----|
| 1.0.0 | YYYY-MM-DD | Initial | |
