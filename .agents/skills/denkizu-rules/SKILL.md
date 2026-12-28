---
name: denkizu-rules
description: >-
  On-demand workflow and domain rules for automating Japanese residential
  electrical layout drawings (電気図) in Jw_cad (.jww v700). Activate when
  analyzing floor plans, preparing electrical JWW files, placing symbols/blocks,
  routing wires, or reviewing outputs against business rules.
---

# `denkizu-rules` — Quy trình & Kiểm tra Nghiệp vụ

Chỉ load skill này khi thực hiện công việc triển khai, phân tích hoặc kiểm thử bản vẽ điện `電気図`.

## Checklist thực thi chuẩn

1. **Đầu vào của App (3 bước gọn nhẹ, không dò folder dự án):**
   - Tải **file mặt bằng A3 (`.jww`)** *(bắt buộc)*.
   - Tải **file đề điện khách hàng / `仮図CB` (`.pdf`)** *(tùy chọn)*.
   - Vị trí/thư mục xuất file điện: **mặc định là thư mục chứa file A3** (cùng cấp với file A3; cho phép đổi thủ công), và xác nhận mã công trình cho `PROJECT TITLE`.
2. **Chuẩn bị file (tuyệt đối không sửa `A-03...` gốc):**
   - Copy `A-03...` → `Z【電気図】<mã công trình>.jww`.
   - Đổi `PROJECT TITLE` khớp mã căn; đổi `DRAWING TITLE` từng tầng thành `<Tên tầng>　電灯コンセント図`.
   - Quét từ khóa góc bản vẽ (`採光`, `換気`, `排煙`, `必要面積(㎡)`, `有効面積(㎡)`, `有効排煙窓高さ`, `採光補正係数:`), **trình bày cho người dùng CONFIRM rồi mới xóa**.
   - Dồn toàn bộ entity nền về **`GFLF`**, đảm bảo **`G0L0` trống hoàn toàn**.
3. **Phân tích mặt bằng & áp quy tắc (`rules/electrical-rules.json`):**
   - Đọc `docs/library-catalog.md` nếu cần tra block hoặc thuộc tính ký hiệu.
   - Xác định rõ từng phòng, vật thể chức năng (`WM`, hình bồn rửa, `RF.`, bếp, bồn tắm, bệ xí) và loại `BALCONY` (thường vs **roof balcony**).
   - Ưu tiên yêu cầu tay trong `仮図CB` nếu có; phần còn lại áp dụng quy tắc chuẩn.
   - **Không ghi đè `PenStyle` của nét bên trong ký hiệu/block đối tượng.**
4. **Đi dây trên `G0L0`:**
   - Chỉ vẽ đường dây bằng **`PenStyle = 1`**, **`PenColor = 102`**, **`PenWidth = 1`**.
   - Đi dây trực giao (ngang/dọc), không men theo tường (trừ dây cầu thang), bo tròn góc nối bằng cung **`R = 50` mm** (`1.0 mm @ 1/50`).
5. **Bàn giao:**
   - Thông báo các điểm cần người dùng tự kiểm tra trong Jw_cad (đặc biệt `LD` lớn/nhỏ, `roof balcony`, `HALL` tầng 2, yêu cầu KH từ `仮図CB`).
   - **Chỉ xuất PDF sau khi người dùng CONFIRM** (điện đỏ, nền đen trắng, cùng cấp `A-03...`).

## Tham chiếu chi tiết
- **Quy tắc bố trí đầy đủ (đọc trước khi đặt thiết bị):** `references/quy-tac-bo-tri.md`
- Hình ký hiệu chuẩn: `assets/`
- Kế hoạch triển khai: `docs/PLAN.md`
- Đặc tả đầy đủ: `docs/spec-v3.1.md`
- Nhật ký quyết định: `docs/decisions-log.md`
- Định dạng JWW v700: `docs/jww-v700-format.md`
