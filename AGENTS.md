# AGENTS.md — `camcad` (Bộ nhớ lõi)

> Dự án **app tự động hóa** triển khai bản vẽ điện nhà ở Nhật Bản (`電気図`) trên **Jw_cad (`.jww` v700)**: **tải file mặt bằng A3 (`.jww`) → tải file đề điện KH (`.pdf`, tùy chọn) → chọn vị trí xuất → xuất file điện `.jww`**.
> File này giữ ngắn gọn để tiết kiệm token. **Chỉ đọc file chi tiết trong bảng Chỉ mục khi tác vụ cần đến.**

## 1. Quy tắc bất biến (KHÔNG ĐƯỢC VI PHẠM)

1. **Không sửa file `A-03...` gốc.** Luôn copy ra `Z【電気図】<mã công trình>.jww` rồi mới dọn dẹp trên bản copy.
2. **2 điểm bắt buộc chờ người dùng CONFIRM:**
   - Trước khi xóa bảng tính góc bản vẽ (`採光` / `換気` / `排煙` / `必要面積(㎡)` / `有効面積(㎡)`).
   - Trước khi xuất PDF cuối (lưu cùng cấp `A-03...`; **phần điện màu đỏ, nền đen trắng**).
3. **Layer:** Dồn toàn bộ nền A3 về **`GFLF`** (`Group F / Layer F`). Làm trống hoàn toàn và vẽ toàn bộ điện trên **`G0L0`** (`Group 0 / Layer 0`).
4. **Đường dây điện:** Thống nhất **`PenStyle = 1`**, **`PenColor = 102`**, **`PenWidth = 1`**, đi **trực giao** (ngang/dọc), bo tròn góc **`R = 50` mm** (`1.0 mm` trên giấy A3 tỷ lệ `1/50`).
5. **Ký hiệu / Block đối tượng điện:** **LUÔN giữ nguyên nét gốc** (`S=2`, `S=3`, `S=33` trong `洗面`, vòng tròn/block…). **Không ghi đè về `S=1`.**
6. **Luồng App đơn giản (không dò thư mục phức tạp):**
   - Input 1 (bắt buộc): file mặt bằng A3 (`.jww`).
   - Input 2 (tùy chọn): file đề điện khách hàng / `仮図CB` (`.pdf`). Có file & có yêu cầu → ưu tiên theo KH (cân chỉnh độ hợp lý); không tải / không có yêu cầu → theo quy tắc chuẩn.
   - Input 3: vị trí xuất file điện — **mặc định là thư mục chứa file A3** (cùng cấp với file A3; cho phép người dùng đổi thủ công nếu muốn).
7. **Tên & tiêu đề:** `PROJECT TITLE` trùng mã công trình nhận (lưu ý series 2–3+ căn). `DRAWING TITLE` từng tầng: `<Tên tầng>　電灯コンセント図` (`１階`, `２階`, `３階`, `PH階`). Không cần bận tâm `SHEET NO`.
8. **Nguyên tắc nghiệp vụ:** Không tự bịa quy tắc điện. Điểm chưa rõ phải hỏi người dùng xác nhận và cập nhật `docs/decisions-log.md`.

## 2. Tóm tắt quy tắc phòng (bản ngắn)

- **`CLO` / `STO`:** Không đặt thiết bị điện. **`WIC` / `PAN`:** tạm bỏ qua.
- **`LAV` / `TOIRE` / `WC`:** 1 đèn downlight + 1 `2E`.
- **`PR`:** Lavabo nhận diện bằng **hình bồn** (`洗面`), máy giặt bằng chữ **`WM`** (`洗2E`). Chỉ lavabo → **1 đèn**; cả lavabo + máy giặt → **2 đèn**. Nếu nhà nhỏ tách ra 2 chỗ/tầng khác nhau → thiết bị đi theo từng vật thể.
- **`K` (bếp):** Mặc định **2 bóng ở bếp + 3 bóng khu vực nấu**; ổ cắm đi theo từng thiết bị (`ﾚﾝｼﾞﾌｰﾄﾞ`, `食洗`, `冷2E H=2000`, `調2E H=1200`, `ｶｳﾝﾀｰ上 H=985`).
- **`LD`:** Nhỏ → 1 đèn móc treo; 1 đèn không đủ → chia 2 phần, 2 đèn. Nhà PS: 4 downlight quanh đèn xa bếp; nhà LS: không.
- **`BR` / `SR`:** Tương tự nhau (1 đèn trần `R=1.5`, 1 `AC`, 1 `TV`, ~2 ổ `2`).
- **`HALL`:** Ổ `2` thường đặt ở **T1, T3** (đôi khi PH; T2 linh hoạt).
- **`BALCONY`:** Chỉ đặt đèn `外` / ổ `2WPE` khi là **roof balcony** (lộ thiên, vai trò mái).
- **Hậu tố `T` (`2ET`, `洗2ET`…):** Mặc định **không `T`** theo `Pattern.jww`.
- **Nguồn ký hiệu:** `00. Z【電気図】 Pattern.jww` **+ các block người đi trước để lại**.

- **Công tắc:** không đặt ở trụ; `LAV`/`PR` ưu tiên ngoài phòng phía `HALL`; `BR`/`SR` trong phòng.
- **Ổ cắm/thiết bị:** nửa sọc quay về phía tường.
- **`LAV` dưới cầu thang:** đèn gắn tường thay downlight.

## 3. Chỉ mục tài liệu (đọc theo nhu cầu)

| Khi nào cần đọc | File |
|---|---|
| Quy tắc bố trí chi tiết từng phòng | `.agents/skills/denkizu-rules/references/quy-tac-bo-tri.md` |
| Kế hoạch và giai đoạn đang làm | `docs/PLAN.md` |
| Xem toàn bộ đặc tả nghiệp vụ v3.1 | `docs/spec-v3.1.md` |
| Kiểm tra quyết định đã chốt (tránh hỏi lại) | `docs/decisions-log.md` |
| Tra danh mục block, preset `Pattern.jww`, thuộc tính `G0L0` | `docs/library-catalog.md` |
| Code/sửa parser hoặc writer JWW v700 | `docs/jww-v700-format.md` + `tools/jww_parser.ps1` |
| Đọc cấu hình Rule Engine | `rules/electrical-rules.json` |
| Đường dẫn dữ liệu mẫu (`Practice`, `下鶴間02093③`) | `samples/README.md` |
| Kích hoạt hướng dẫn quy trình đầy đủ | `.agents/skills/denkizu-rules/SKILL.md` |

## 4. Cách giữ bộ nhớ sạch khi làm việc

- Mỗi lần chốt thêm quy tắc mới → thêm 1 dòng vào `docs/decisions-log.md` và cập nhật `rules/electrical-rules.json`; chỉ sửa `AGENTS.md` nếu là quy tắc lõi bắt buộc luôn nhớ.
- Không nhồi log thô hoặc dump JSON lớn vào `AGENTS.md`.
