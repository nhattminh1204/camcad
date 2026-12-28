# Nhật ký Quyết định Nghiệp vụ (`decisions-log.md`)

> Ghi ngắn gọn các quyết định **đã chốt** để AI ở các phiên sau không hỏi lại và không suy diễn sai.

| ID | Ngày | Quyết định đã chốt | Ghi chú / Lý do |
|---|---|---|---|
| **D01** | 2026-12-26 | Phần mềm chính là **Jw_cad (`.jww` v700)**; xem `仮図CB` bằng PDF. | 1 căn nhà = 1 file `.jww` chứa đủ khung A3 các tầng (`1, 2, 3, PH`). |
| **D02** | 2026-12-26 | **Luôn làm điện ở `final step`** (kể cả không có `仮図CB`). | Ghi đè câu ban đầu "không có CB thì không làm". `仮図CB` chỉ quyết định làm theo yêu cầu KH hay quy tắc chuẩn. |
| **D03** | 2026-12-26 | Đầu vào: cho người dùng **chọn đường dẫn căn nhà**, xác nhận có `仮図CB` không, và chọn nơi lưu file điện. | Tránh đoán sai cấu trúc folder biến thể. |
| **D04** | 2026-12-26 | **Không sửa `A-03...` gốc**; copy sang `Z【電気図】<mã>.jww` rồi mới dọn dẹp. | `PROJECT TITLE` phải trùng mã công trình nhận (lưu ý series 2–3+ căn). |
| **D05** | 2026-12-26 | `DRAWING TITLE` từng tầng: `<Tên tầng>　電灯コンセント図`. **Bỏ qua `SHEET NO`.** | Ưu tiên vẽ đúng phần điện. |
| **D06** | 2026-12-26 | Phải **CONFIRM trước khi xóa** bảng tính góc bản vẽ (`採光`/`換気`/`排煙`…) và **CONFIRM trước khi xuất PDF**. | PDF đặt cùng cấp `A-03`, phần điện màu đỏ, còn lại đen trắng. |
| **D07** | 2026-12-26 | Nền A3 dồn về **`GFLF`**; toàn bộ điện vẽ trên **`G0L0`** trống hoàn toàn. | Không cần kiểm tra thêm thiết lập Jw_cad ban đầu. |
| **D08** | 2026-12-26 | **Đường dây thống nhất `S = 1`** (`PenColor=102`, `PenWidth=1`, bo góc **`R = 50` mm**). **Giữ nguyên nét gốc bên trong ký hiệu/block.** | Các file cũ có `S=31` (`01`, `14`) là do lúc mới học chưa thống nhất; `S=2/3/33` là nét bên trong `洗面`. |
| **D09** | 2026-12-26 | **Tái sử dụng `00. Z【電気図】 Pattern.jww` + các block người đi trước để lại** (`hh`, `ffg`, `1..98`…). | Không tự thay thế block cũ khi chưa được yêu cầu. |
| **D10** | 2026-12-26 | Cao độ `H=` mặc định lấy theo `Pattern.jww` (`ｶｳﾝﾀｰ上`: `H=985`, `冷2E`: `H=2000`, `調2E`: `H=1200`). | Hậu tố `T` (`2ET`, `洗2ET`…) ít gặp (`07`, `10`, PDF `③1`) — mặc định không `T`. |
| **D11** | 2026-12-26 | **`CLO`/`STO`:** không đặt điện. **`WIC`/`PAN`:** tạm bỏ qua. **`LAV`/`TOIRE`/`WC`:** tên toilet. **`BR`≈`SR`.** | `PR`: chỉ lavabo → 1 đèn, cả lavabo + `WM` → 2 đèn; tách phòng thì ổ cắm đi theo vật thể. |
| **D12** | 2026-12-26 | **`K`:** 2 bóng bếp + 3 bóng nấu. **`LD`:** nhỏ 1 bóng lớn, lớn 2 bóng lớn + 4 xung quanh. **`HALL`:** ổ `2` ở T1, T3 (có khi PH; T2 linh hoạt). **`BALCONY`:** chỉ đặt `外`/`2WPE` cho **roof balcony** lộ thiên. | Xác nhận ở lượt chốt cuối v3.0. |
| **D13** | 2026-12-26 | **Đổi sang mô hình App 3 input đơn giản:** *(1)* Tải file mặt bằng A3 (`.jww`, bắt buộc); *(2)* Tải file đề điện KH / `仮図CB` (`.pdf`, tùy chọn); *(3)* Chọn vị trí xuất file điện. | Bỏ bước tự dò cây thư mục `02 申請データ`/`03 CB` rườm rà — người dùng chọn thẳng file cho nhanh. |
| **D14** | 2026-12-26 | **Mặc định nơi xuất file điện** là **thư mục chứa file A3** (cùng cấp `A-03...`), cho phép đổi thủ công nếu muốn. | Giảm thao tác chọn lại folder; đồng bộ với nơi xuất PDF cuối. |
| **D15** | 2026-12-28 | Công tắc không đặt ở trụ; `LAV`/`PR` ngoài phòng phía `HALL`; `BR`/`SR` trong phòng; ngoại lệ phải ghi lý do. | |
| **D16** | 2026-12-28 | Nửa sọc của ổ cắm/thiết bị quay về tường; ổ `2` trong bộ sát tường. | |
| **D17** | 2026-12-28 | Cầu thang: tầng dưới có công tắc 2 chiều và mũi tên lên; tầng trên có đèn chiếu xuống và công tắc; ghi `NFへ`. | |
| **D18** | 2026-12-28 | Dây không men theo tường (trừ dây cầu thang). | |
| **D19** | 2026-12-28 | Ổ mặt quầy bếp là `2`, không phải `2E`. Downlight có/không chấm là một loại. | |
| **D20** | 2026-12-28 | `LAV` dưới `STA`: đèn gắn tường thay downlight. | |
| **D21** | 2026-12-28 | `LD`: 1 đèn, không đủ thì 2, đặt tại trọng tâm. PS: 4 downlight quanh đèn xa bếp; LS: không. Thay phần `LD` của D12. | |
| **D22** | 2026-12-28 | Bếp nhà LS: lối nấu ăn 1 đèn móc treo. `R` = điều khiển nước nóng, `BR` = điều khiển phòng tắm. | |
| **D23** | 2026-12-28 | App cho tích chọn 1-n phòng để làm điện; viết bằng C#. | |
