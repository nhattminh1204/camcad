# Đặc tả Nghiệp vụ: Hệ thống Tự động hóa Triển khai Bản vẽ Điện Nhà ở Nhật Bản (`電気図`)

> **Cập nhật 2026-12-28:** các quyết định từ D15 trong `decisions-log.md` thay thế nội dung cũ nếu khác nhau.

> **Phiên bản:** v3.2 — **ĐÃ CHỐT** (cập nhật mô hình App 3 input đơn giản theo D13).
> **Cơ sở dữ liệu khảo sát:** Xác nhận trực tiếp từ anh/chị + phân tích nhị phân **25 file `.jww`/`.BAK`** tại `D:\Minh Nhat\02. Dien\Practice` (gồm `00. Z【電気図】 Pattern.jww` và 20 bản vẽ điện hoàn thiện) + 2 file PDF mẫu của `下鶴間02093③`.
>
> **Ký hiệu trạng thái:**
> - ✅ **[ĐÃ XÁC NHẬN]** — Quy tắc nghiệp vụ do anh/chị trực tiếp xác nhận.
> - 🔍 **[SUY LUẬN TỪ DỮ LIỆU]** — Rút ra từ thống kê thực tế 20 bản vẽ hoàn thiện & `Pattern.jww`.
> - ⚠️ **[LƯU Ý MỞ]** — Biến thể nhỏ / ít gặp, để dạng tham số cấu hình hoặc xác nhận thủ công khi chạy.

---

## 1. Quy trình Nghiệp vụ Tổng thể

```mermaid
flowchart TD
    A["1. Tải file mặt bằng A3 (.jww) — bắt buộc"] --> B["2. Tải file đề điện KH / 仮図CB (.pdf) — tùy chọn"]
    B --> C["3. Vị trí xuất (mặc định: thư mục chứa file A3)"]
    C --> D["Copy A-03... → Z【電気図】<mã công trình>.jww"]
    D --> E["Đổi PROJECT TITLE & DRAWING TITLE từng tầng"]
    E --> F["Đề xuất vùng bảng tính góc (採光/換気/排煙) → Người dùng CONFIRM → Xóa"]
    F --> G["Dồn toàn bộ nền A3 về Group F / Layer F; làm trống G0L0"]
    G --> H{"Có tải file đề điện KH (kèm yêu cầu)?"}
    H -- "Có" --> I["Triển khai theo yêu cầu KH (có cân chỉnh độ hợp lý)"]
    H -- "Không" --> J["Triển khai theo quy tắc nghiệp vụ chuẩn"]
    I --> K["Đi dây trực giao màu đỏ, S=1, bo góc R=50 trên G0L0"]
    J --> K
    K --> L["Xuất .jww → Người dùng mở Jw_cad kiểm tra & CONFIRM"]
    L --> M["Xuất PDF cùng cấp (điện đỏ, nền đen trắng)"]
```

- ✅ **Phần mềm:** Jw_cad (`.jww`, version `700`); hồ sơ `仮図CB` xem bằng PDF.
- ✅ **Phạm vi 1 file:** 1 công trình = 1 căn nhà; tất cả các tầng (`1`, `2`, `3`, `PH`) nằm chung trong **1 file `.jww`**.

---

## 2. Điều kiện Xác định Triển khai Điện

- ✅ **Quy tắc chính thức:** **Luôn luôn triển khai điện khi ở bước cuối (`final step`).**
- ✅ **Vai trò của `仮図CB` (`.../<Tên người làm>/03 CB/...karizu cb.../*.pdf`):**
  - **Không có `仮図CB`** hoặc **có `仮図CB` nhưng không có nét vẽ yêu cầu điện** → triển khai theo kiến thức & quy tắc chuẩn.
  - **Có `仮図CB` kèm nét vẽ/ghi chú điện của KH** → triển khai theo yêu cầu KH, vẫn phải cân chỉnh cho hợp lý vì nét vẽ tay chỉ mang tính tương đối.

---

## 3. Quy tắc Xử lý File Đầu vào & Chuẩn bị Bản vẽ

- ✅ **Đầu vào dạng App 3 bước (không dò thư mục phức tạp):**
  1. Tải **file mặt bằng A3 (`.jww`)** *(bắt buộc)*.
  2. Tải **file đề điện khách hàng / `仮図CB` (`.pdf`)** *(tùy chọn)*.
  3. Chọn **vị trí/thư mục xuất file điện** — **mặc định là thư mục chứa file A3** (cùng cấp `A-03...`, cho phép đổi thủ công).
- ✅ **Bảo toàn file gốc:** Tuyệt đối **không chỉnh sửa `A-03...`**. Copy thành `Z【電気図】<mã công trình>.jww` rồi mới dọn dẹp bên trong file điện.
  - Lưu ý kiểm tra kỹ mã căn vì 1 series khu đất thường có 2–3+ căn (`1号棟`, `2号棟`...).
- ✅ **`PROJECT TITLE`:** Phải trùng đúng tên công trình người thực hiện nhận (có thể có số thứ tự căn ở cuối).
- ✅ **`DRAWING TITLE` từng khung A3:** `<Tên tầng>　電灯コンセント図` (ví dụ `１階　電灯コンセント図`, `２階　電灯コンセント図`, `３階　電灯コンセント図`, `PH階　電灯コンセント図`).
- ✅ **`SHEET NO`:** Không cần ràng buộc phức tạp; ưu tiên vẽ đúng phần điện.
- ✅ **Xóa các bảng tính góc bản vẽ:** Phải **khoanh vùng/đề xuất và chờ người dùng CONFIRM trước khi xóa** để tránh xóa nhầm.
  - 🔍 Dấu hiệu nhận diện từ các file `A-03` vs `Z【電気図】`: các bảng tính góc trên phải chứa từ khóa **`採光`**, **`換気`**, **`排煙`**, **`必要面積(㎡)`**, **`有効面積(㎡)`**, **`有効排煙窓高さ`**, **`採光補正係数:`**.
- ✅ **Group / Layer:** Dồn toàn bộ bản vẽ A3 gốc về **Group F / Layer F** để **`G0L0` (Group 0 / Layer 0) trống hoàn toàn**; vẽ toàn bộ đối tượng điện trên **`G0L0`**.
- ✅ **Màu sắc & thuộc tính:** Thuộc tính nét lấy theo file mẫu; khi xuất bản, **toàn bộ đối tượng điện màu đỏ, phần còn lại đen trắng**. Không cần kiểm tra thêm thiết lập Jw_cad ban đầu.
- ✅ **Xuất PDF:** Không tự động xuất trước khi kiểm tra; chỉ xuất **sau khi người dùng confirm**, đặt cùng cấp thư mục với `A-03...`.

---

## 4. Danh mục Khu vực Chức năng trong Nhà

| Nhóm | Ký hiệu trên mặt bằng | Tần suất / 24 nhà | Dấu hiệu nhận diện |
|---|---|---|---|
| Sinh hoạt chính | `LDK` (gồm `LD` và bếp `K`) | 24/24 | Nhãn `LDK`, `RF.`, `L=2250/2550`, bếp nấu, chậu rửa, quầy bếp |
| Phòng ngủ / đa năng | `BR-1..4`, `SR`, `SR-1/2` | 23/24 (`BR`), 14/24 (`SR`) | Nhãn `BR*` / `SR*` (`※居室として利用しない`) |
| Khu ướt | `PR`, `UB` | 24/24 | `PR`: hình bồn rửa (`洗面台`/`D=530`) & chữ **`WM`** (máy giặt); `UB`: bồn tắm (`1616`...) |
| Vệ sinh | `LAV`, `TOIRE`, `WC` ✅ | 24/24 | Nhãn `LAV`/`TOIRE`/`WC` + hình bệ xí |
| Giao thông | `PORCH`, `ENT`, `HALL`, `STA` | 24/24 | Nhãn tương ứng, `主要出入口`, `POST`, mũi tên `UP`/`DN`, `PHFへ` |
| Ngoại thất | `BALCONY` (gồm **thường** & **roof balcony**) | 19/24 | Ban công lộ thiên trên tầng khác đóng vai trò mái/sân thượng = **roof balcony** ✅ |
| Kho / không đặt | `CLO` (20/24), `STO` (14/24) | — | ✅ **Không đặt thiết bị điện** |
| Ít gặp (tạm bỏ qua) | `WIC` (10/24), `PAN` (2/24) | — | ✅ Ghi chú lại, tạm thời bỏ qua |

---

## 5. Danh mục Đối tượng Điện & Thư viện / Block Tương ứng

- ✅ **Nguồn sử dụng:** File thư viện **`00. Z【電気図】 Pattern.jww`** **và các block có sẵn do người đi trước để lại** trong các bản vẽ mẫu.
- 🔍 **8 nhóm preset trong `Pattern.jww`:** `FIRST` (`HOM THU`, `GA`, `GARAGE`, `PORCH`, `CONG TAC`), `PR` (tách sẵn `LAVABO` & `MAY GIAT`), `UB`, `STA - BAL`, `LAV`, `KC` (`BEP GA`, `MAY RUA BAT`, `O CAM TU LANH`, `O CAM CSUAT LON`), `LDK` (`DIEU HOA`, `TIVI`), `BR - SR` (`DIEU HOA`, `TIVI`).
- 🔍 **Các Block chính:**
  - Block đánh số (khớp `Pattern.jww`): `1, 2, 3, 4, 6, 7, 26, 30, 32, 42, 43, 46, 55, 72, 75, 98`.
  - Block người đi trước để lại (tái sử dụng): `hh`, `ffg`, `lua`, `sfsfdf`, `thoat nuoc`, `bcaz`, `vx`, `khoi(1)`, `khoi(2)`, `Lot san`…
- 🔍 **Ký hiệu hình tròn chiếu sáng (`G0L0`, tỷ lệ `1/50`):**
  - **Cặp vòng tròn đồng tâm `R = 2.0 mm` + `R = 1.2 mm`** = **Downlight (`ﾀﾞｳﾝﾗｲﾄ`)**
  - **Vòng tròn đơn `R = 1.5 mm`** = **Đèn trần (`引掛ｼｰﾘﾝｸﾞ`)**
- ✅ **Cao độ `H=` mặc định:** Lấy đúng theo **`00. Z【電気図】 Pattern.jww`** (`ｶｳﾝﾀｰ上`: **`H=985`**, `冷2E`: **`H=2000`**, `調2E`: **`H=1200`**).
- ⚠️ **Hậu tố `T` (`2ET`, `2WPET`, `洗2ET`, `調2ET`, `冷2ET`):** Xuất hiện ở `07. 堀ノ内337Ⅱ③1.jww`, `10. 岸根町098①.jww` và PDF `③1` (có thể tùy loại nhà/khu vực). **Mặc định dùng dạng không `T` theo `Pattern.jww`**, cho phép cấu hình nếu dự án yêu cầu.

---

## 6. Ma trận Đối tượng Điện theo Từng Khu vực & Quy tắc Số lượng

| Khu vực | Thiết bị điện chuẩn | Quy tắc số lượng & vị trí | Trạng thái |
|---|---|---|---|
| **`PORCH`** | Đèn ngoài cảm biến (`外` + `ｾﾝｻｰ`), `POST`/intercom con | 1 bộ đèn ngoài + `ｾﾝｻｰ`; `2WPE` tùy bố trí | 🔍 |
| **`ENT`** | Downlight, công tắc **`P`**, công tắc **`3`** | 1 đèn (med=1), 1 `P` (điều khiển đèn ngoài), 1 `3` (nếu thông `HALL`/`STA`) | 🔍 |
| **`HALL`** | Downlight, công tắc **`3`**, ổ cắm **`2`** | Ổ cắm **`2`**: thường đặt ở **tầng 1 và tầng 3** (có khi **PH**; tầng 2 linh hoạt theo thực tế). Đèn theo chiều dài hành lang | ✅ (ổ `2`) / 🔍 |
| **`STA`** | Công tắc **`3`** (và **`4`** khi 3+ vị trí), nhãn **`1Fへ`/`2Fへ`/`3Fへ`/`PHFへ`** | Mỗi đầu/cuối vế thang đặt `3` + ký hiệu tầng liên kết | 🔍 |
| **`LAV` / `TOIRE` / `WC`** | Downlight, ổ cắm **`2E`** | 1 đèn + 1 `2E` (có đất cho toilet) | ✅ (tên) / 🔍 |
| **`PR`** | **`洗面`**, **`洗2E`**, Downlight | **Chỉ có lavabo → 1 đèn; có cả lavabo + máy giặt → 2 đèn.** Nhận diện lavabo bằng **hình bồn**, máy giặt bằng chữ **`WM`**. Nếu nhà nhỏ tách 2 thiết bị ra 2 chỗ/2 tầng khác nhau → `洗面` đi theo bồn rửa, `洗2E` đi theo `WM`. | ✅ |
| **`UB`** | Thiết bị `UB` (block `32`), công tắc/remote ngoài cửa `UB`, `2WPE` gần `給湯器` | Đặt ngoài cửa phòng tắm & cạnh bình nóng lạnh ngoài nhà | 🔍 |
| **Khu bếp (`K` trong `LDK`)** | Downlight, `ﾚﾝｼﾞﾌｰﾄﾞ`, `食洗`, `冷2E` (`H=2000`), `調2E` (`H=1200`), `2` (`ｶｳﾝﾀｰ上` `H=985`) | **Mặc định 2 bóng ở bếp + 3 bóng ở khu vực đứng nấu nướng.** Ổ cắm đi đúng theo từng thiết bị bếp (`RF.`, chậu/máy rửa bát, bếp nấu, quầy) | ✅ (đèn) / 🔍 |
| **Khu `LD` (trong `LDK`)** | Đèn trần lớn (`R=1.5`), Downlight (`R=2+1.2`), `AC` + `200V`, `TV` + `空`, ổ `2` (med=2) | **Phòng nhỏ → 1 bóng lớn (`R=1.5`); phòng lớn → 2 bóng lớn kèm 4 bóng xung quanh (downlight).** `AC`+`200V` 1 bộ, `TV`+`空` 1 bộ | ✅ (đèn) / 🔍 |
| **`BR` / `SR`** | Đèn trần (`R=1.5`), `AC`, `TV`, ổ `2` | Bố trí tương tự nhau: 1 đèn trần, 1 `AC`, 1 `TV`, thường **2 ổ `2`** (min 1, max 4) | ✅ (tương đồng) / 🔍 |
| **`BALCONY`** | Đèn **`外`**, ổ chống nước **`2WPE`** | **Chỉ đặt khi là Roof Balcony** (ban công lộ thiên nằm trên tầng khác, đóng vai trò là mái/sân thượng). Không đặt cho ban công thường có mái che hẳn hoi. | ✅ |
| **`CLO` / `STO`** | *(Không có)* | **Không đặt thiết bị điện** | ✅ |
| **`WIC` / `PAN`** | *(Tạm bỏ qua)* | Ít gặp, ghi chú mở cho phiên bản sau | ✅ |

---

## 7. Quy tắc Kết nối & Đi dây

- ✅ + 🔍 **Hình học đường dây:** Đi dây **trực giao (ngang/dọc)** — thực tế **99% đoạn dài là ngang/dọc**.
- ✅ **Bo tròn góc nối 2 đường thẳng:** Lệnh **B (Corner)** với bán kính **`R = 50` mm** thực tế (**`R = 1.0 mm`** trên giấy A3 tỷ lệ `1/50`). Đã xác thực bằng `655` cung `S=1, R=1.0` + `135` cung `S=31, R=1.0` trên 20 bản vẽ thật.
- ✅ **Thống nhất kiểu nét đường dây:** Toàn bộ đường dây điện bắt buộc thống nhất dùng **`S = 1`** (`PenColor = 102`, `PenWidth = 1`, bo góc `R = 50` mm = `1.0 mm @ 1/50`). *(Các bản vẽ cũ có `S = 31` là do lúc mới học chưa thống nhất.)*
- ✅ **Giữ nguyên nét ký hiệu đối tượng:** Các nét, kiểu nét và hình học bên trong **ký hiệu / block đối tượng điện** (ví dụ `S=2`, `S=3`, `S=33` trong ký hiệu tủ lavabo `洗面`, các vòng tròn/block của công tắc, đèn, ổ cắm...) **luôn luôn giữ nguyên gốc**, không bị ghi đè về `S = 1`.
- 🔍 **Bằng chứng dữ liệu cũ (đã đối chiếu trước khi chốt):**
  - `05. 白鳥331Ⅲ④4.jww` (302 `S=1`, 0 `S=31`), `07. 堀ノ内337Ⅱ③1.jww` (274 `S=1`, 0 `S=31`), `13. 三輪町0229③2.jww` (300 `S=1`, 1 `S=31`).
  - `01. 綱島西511⑨2.jww` (93 `S=1`, 92 `S=31`), `14. 東小倉009②2.jww` (286 `S=1`, 94 `S=31`), `00. Pattern.jww` (112 `S=1`, 5 `S=31`).
  - `S=2` (133), `S=3` (35), `S=33` (7): toàn bộ ngắn `≤ 2.8mm`, nằm sát ký hiệu `洗面` (được giữ nguyên theo quy tắc trên).

---

## 8. Các Trường hợp Ngoại lệ

1. **Nhà 2 tầng nhỏ bị tách công năng `PR`:** Lavabo đặt 1 chỗ (hoặc 1 tầng), máy giặt `WM` đặt chỗ/tầng khác → hệ thống gắn **`洗面`** theo hình bồn rửa và **`洗2E`** theo chữ **`WM`**, không phụ thuộc vào việc có nằm trong `PR` hay không.
2. **File `仮図CB` có nét vẽ tay yêu cầu điện:** Phải ưu tiên yêu cầu của khách hàng và gắn cờ để người dùng kiểm tra độ hợp lý.
3. **Roof Balcony vs Balcony thường:** Chỉ đặt `外` / `2WPE` cho Roof Balcony (lộ thiên, vai trò mái).
4. **Phòng `WIC` / `PAN` / `PH` ít gặp hoặc `T` suffix:** Giữ ghi chú mở, không cứng nhắc đoán.
5. **Bất thường dữ liệu mẫu:** [Z【電気図】下鶴間02093③2.pdf](file:///D:/Minh%20Nhat/02.%20Dien/Practice/%E4%B8%8B%E9%B6%B4%E9%96%9302093%E2%91%A2/2%E5%8F%B7%E6%A3%9F-Yen/02%20%E7%94%B3%E8%AB%8B%E3%83%87%E3%83%BC%E3%82%BF/5.%20%E3%80%90%E7%B4%8D%E5%9B%B3%E3%80%91/%E3%80%90%E7%B4%8D%E5%9B%B3%E3%80%91%E4%B8%8B%E9%B6%B4%E9%96%9302093%E2%91%A22/Z%E3%80%90%E9%9B%BB%E6%B0%97%E5%9B%B3%E3%80%91%E4%B8%8B%E9%B6%B4%E9%96%9302093%E2%91%A22.pdf) ghi `PROJECT TITLE: 下鶴間02093③1` và mặt bằng khác với `【仮図CB】③2` — là sai sót kỹ thuật/bản luyện tập; hệ thống phải kiểm tra đối chiếu `PROJECT TITLE` với tên công trình người dùng nhập.

---

## 9. Quy tắc Kiểm tra & Xác nhận Kết quả (Human-in-the-loop)

1. **Xác nhận đầu vào:** Đường dẫn thư mục căn nhà, có/không có `仮図CB`, nơi lưu file điện, kiểm tra `PROJECT TITLE` khớp mã căn.
2. **Xác nhận trước khi xóa bảng tính góc (`採光`/`換気`/`排煙`):** Hiển thị danh sách/vùng bảng tính phát hiện được để người dùng duyệt trước khi xóa.
3. **Xác nhận bản vẽ hoàn chỉnh trước khi xuất PDF:** Người dùng mở file `.jww` trong Jw_cad kiểm tra các vị trí nhạy cảm (đặc biệt `LD` lớn/nhỏ, `roof balcony`, `HALL` tầng 2, yêu cầu tay từ `仮図CB`) → confirm → hệ thống mới xuất PDF (điện đỏ, nền đen trắng, cùng cấp `A-03`).

---

## 10. Yêu cầu Kỹ thuật để Chuyển hóa Thành Chương trình

Từ quá trình kiểm thử đọc trực tiếp 25 file `.jww` trong buổi khảo sát, hệ thống tự động hóa hoàn toàn khả thi về mặt kỹ thuật với các module sau:

| Module | Chức năng chính |
|---|---|
| **1. JWW Reader / Writer (v700)** | Đọc/ghi trực tiếp định dạng nhị phân MFC `CArchive` của Jw_cad v700 (`CDataSen`, `CDataEnko`, `CDataTen`, `CDataMoji`, `CDataSunpou`, `CDataSolid`, `CDataBlock`, `CDataList`) — đã chứng minh parse **25/25 file với 0 lỗi**. |
| **2. Project Prep & Cleanup** | Copy `A-03...` → `Z【電気図】<mã>.jww`; cập nhật `PROJECT TITLE` & `DRAWING TITLE` từng tầng; phát hiện khung bảng tính góc bằng từ khóa (`採光`, `換気`, `排煙`...) chờ confirm rồi xóa; chuyển toàn bộ entity gốc sang **`GFLF`**. |
| **3. Floor Plan Analyzer** | Tách từng khung A3 theo tầng (`1`, `2`, `3`, `PH`); nhận diện vùng phòng (`LDK`, `LD`, `K`, `BR`, `SR`, `PR`, `UB`, `LAV/WC`, `ENT`, `PORCH`, `HALL`, `STA`, `BALCONY`, `CLO`, `STO`), nhận diện vật thể chức năng (`WM`, bồn rửa, `RF.`, bếp nấu, bồn tắm, bệ xí, **roof balcony** qua dấu hiệu nằm ngoài/trên tầng khác). |
| **4. Rule Engine (JSON/YAML cấu hình)** | Lưu toàn bộ quy tắc đã xác nhận ở Mục 4–7 (tách biệt dữ liệu khỏi code để dễ tinh chỉnh khi có ngoại lệ mới: hậu tố `T`, cao độ `H=`, số lượng đèn `LD`/`K`/`PR`, ổ `HALL`, `CLO`/`STO` bỏ qua...). |
| **5. Symbol & Block Library** | Nạp trực tiếp ký hiệu & block từ `00. Z【電気図】 Pattern.jww` cùng thư viện block người đi trước để lại (`hh`, `ffg`, `1..98`...). |
| **6. Auto-Router (Orthogonal + R=50)** | Tự động đi dây ngang/dọc từ công tắc → đèn (tránh chồng chéo nếu có thể) và tự động tạo cung bo tròn góc `R = 50` mm (`1.0 mm @ 1/50`), toàn bộ trên `G0L0`, `PenColor = 102`. |
| **7. CB Overlay & Reviewer UI** | Nếu có `仮図CB`, hiển thị trang PDF kèm nhắc người dùng kiểm tra nét vẽ tay; cho phép preview & confirm 2 điểm chốt (xóa bảng tính + xuất PDF đỏ/đen trắng). |
