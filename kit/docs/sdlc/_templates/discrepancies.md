---
type: discrepancies
module: <module-slug>
updated: YYYY-MM-DD
open_blocking: 0
---

# Discrepancies — <Module name>

Đây là nơi duy nhất xử lý mâu thuẫn giữa design, FSD và brief. AI ghi nhận và đề xuất, PM quyết.
Story nào dính discrepancy `blocking: yes` còn `open` thì không được duyệt spec (G1).

Type:
- `design-only`: có trên design, FSD không nhắc
- `fsd-only`: FSD có rule, design không thể hiện
- `conflict`: hai nguồn nói khác nhau
- `missing-state`: design thiếu state (empty/error/...)
- `ambiguity`: không đủ thông tin để hiểu đúng

| ID | Type | Mô tả | Nguồn | Đề xuất của AI | Blocking | Quyết định | Bởi | Status |
|----|------|-------|-------|----------------|----------|------------|-----|--------|
| D-01 | | | SCR-.. / FSD §.. | | yes/no | | | open |
