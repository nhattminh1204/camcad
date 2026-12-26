# Danh mục Thư viện & Block (`library-catalog.md`)

> Trích xuất trực tiếp từ `00. Z【電気図】 Pattern.jww` và 20 bản vẽ điện hoàn thiện trong `D:\Minh Nhat\02. Dien\Practice`.

## 1. Cấu trúc `00. Z【電気図】 Pattern.jww`
- `G0L0`: **875 entity** (`459 Sen`, `213 Moji`, `101 Block`, `99 Enko`, `3 Ten`).
- **8 nhóm preset** (tiêu đề xanh lá `C3`):

| Nhóm preset | Nhãn phụ trong file | Nhãn/ký hiệu chính (`C102`) |
|---|---|---|
| `FIRST` | `HOM THU`, `GA`, `GARAGE`, `PORCH`, `CONG TAC` | `POST`, `外`, `ｾﾝｻｰ`, `2WPE`, `3`, `P` |
| `PR` | `MAY GIAT`, `LAVABO` | `洗2E`, `洗面` *(tách sẵn cho nhà nhỏ)* |
| `UB` | *(phòng tắm)* | Block `32` |
| `STA - BAL` | *(cầu thang / ban công)* | `1Fへ`, `2Fへ`, `3Fへ`, `PHFへ`, `3`, `4`, `外`, `2WPE`, `H=2000` |
| `LAV` | *(toilet)* | `2E` |
| `KC` | `BEP GA`, `MAY RUA BAT`, `O CAM TU LANH`, `O CAM CSUAT LON` | `ﾚﾝｼﾞﾌｰﾄﾞ`, `食洗`, `2`, `ｶｳﾝﾀｰ上` + `H=985`, `冷2E` + `H=2000`, `調2E` + `H=1200` |
| `LDK` | `DIEU HOA`, `TIVI` | `AC`, `200V`, `2`, `TV`, `空` |
| `BR - SR` | `DIEU HOA`, `TIVI` | `AC`, `2`, `TV` |

## 2. Danh mục Block (giữ nguyên & tái sử dụng)
- **Block đánh số trong `Pattern.jww` (16 block):** `1, 2, 3, 4, 6, 7, 26, 30, 32, 42, 43, 46, 55, 72, 75, 98`.
  - Phổ biến nhất trong 20 nhà: `3` (20/20), `2` (20/20), `4` (20/20), `30` (20/20), `55` (20/20), `43` (20/20), `32` (20/20), `42` (20/20), `46` (19/20), `6` (18/20), `98` (18/20), `1` (17/20), `7` (16/20), `72` (16/20), `75` (10/20).
- **Block người đi trước để lại (xuất hiện trong 20 nhà):** `hh` (6/20), `ffg` (4/20), `lua` (3/20), `sfsfdf` (2/20), `thoat nuoc` (2/20), `bcaz`, `vx`, `khoi(1)`, `khoi(2)`, `Lot san`.

## 3. Hình tròn chiếu sáng chuẩn (`G0L0`, giấy A3 tỷ lệ `1/50`)
| Ký hiệu | Bán kính trên giấy (`mm`) | Tần suất / 20 nhà |
|---|---|---|
| **Downlight (`ﾀﾞｳﾝﾗｲﾄ`)** | Cặp đồng tâm **`R = 2.0`** + **`R = 1.2`** | 692 + 576 |
| **Đèn trần (`引掛ｼｰﾘﾝｸﾞ`)** | Đơn **`R = 1.5`** | 119 |
| **Cung bo góc dây** | **`R = 1.0`** (`= 50 mm` thực tế @ `1/50`) | 655 (`S=1`) + 135 (`S=31` cũ) |

## 4. Thuộc tính nhị phân chuẩn (`G0L0`)
| Entity | `PenColor` | `PenStyle` | `PenWidth` | Ghi chú |
|---|---|---|---|---|
| Đường dây điện (`CDataSen` / `CDataEnko`) | `102` | **`1`** *(thống nhất)* | `1` | Bo góc `R=50mm` (`1.0mm@1/50`) |
| Nét bên trong ký hiệu (`洗面`…) | `102` | **Giữ nguyên** (`2`, `3`, `33`…) | **Giữ nguyên** | Không ép về `S=1` |
| Chữ (`CDataMoji`) | `102` | `1` | `0` | — |
| Block (`CDataBlock`) | `2` | `1` | `0` | — |
| Điểm (`CDataTen`) | `9` hoặc `102` | `1` | `0` / `1` | — |

## 5. Cao độ `H=` & từ khóa bảng tính góc `A-03`
- Cao độ mặc định từ `Pattern.jww`: `ｶｳﾝﾀｰ上` = **`H=985`**, `冷2E` = **`H=2000`**, `調2E` = **`H=1200`**, `外/2WPE` = **`H=2000`** (tùy mẫu).
- Từ khóa nhận diện bảng tính góc cần đề xuất xóa (chờ confirm): `採光`, `換気`, `排煙`, `必要面積(㎡)`, `有効面積(㎡)`, `有効排煙窓高さ`, `採光補正係数:`.
