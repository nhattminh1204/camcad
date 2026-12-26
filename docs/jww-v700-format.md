# Tài liệu Kỹ thuật: Định dạng Nhị phân Jw_cad `.jww` v700

> Đọc file này khi viết hoặc sửa parser/writer `.jww`. Đã kiểm chứng parse **25/25 file với 0 lỗi** bằng `tools/jww_parser.ps1`.

## 1. Header
- `0..7`: Magic bytes `JwwData.` (`4A 77 77 44 61 74 61 2E`).
- `8..11`: Version `Int32 LE` = **`700`** (`BC 02 00 00`).
- Encoding chuỗi: **Shift-JIS (codepage 932)**.
- Định dạng chuỗi MFC `CString`: 1 byte độ dài `L` (`< 0xFF`) + `L` bytes (nếu `L == 0xFF` đọc `UInt16`, nếu `0xFFFF` đọc `UInt32`).

## 2. Serialization MFC `CArchive`
- Trước entity đầu tiên (`0xFFFF <schema:u16> <nameLen:u16> <ASCII className>`) là `dwCount` (`UInt32 LE`).
- **Class tag map:** `nextId` bắt đầu từ `1`.
  - Khi gặp `0xFFFF`: đọc `schema(u16)`, `nlen(u16)`, `className`, gán `classMap[nextId++] = className`.
  - Khi gặp `tag & 0x8000`: tra `classMap[tag & 0x7FFF]`.
  - **Quan trọng:** sau mỗi entity object, **cũng tăng `nextId++`** (MFC đánh số cả class def và object instance chung 1 bảng!).

## 3. Common Base Header (`CData`, 15 bytes khi `ver >= 351`)
| Field | Type | Size |
|---|---|---|
| `m_lGroup` | `UInt32` | 4 |
| `m_nPenStyle` | `Byte` | 1 |
| `m_nPenColor` | `UInt16` | 2 |
| `m_nPenWidth` | `UInt16` | 2 |
| `m_nLayer` | `UInt16` | 2 (`0..15` = `0..F`) |
| `m_nGLayer` | `UInt16` | 2 (`0..15` = `0..F`) |
| `m_sFlg` | `UInt16` | 2 |

## 4. Payload sau base header (v700)
- **`CDataSen` (32B):** `x1, y1, x2, y2` (`4 × double`).
- **`CDataEnko` (60B):** `cx, cy, r, startRad, arcRad, tiltRad, flat` (`7 × double`) + `bFullCircle` (`Int32`).
- **`CDataTen` (20B+):** `x, y` (`2 × double`) + `m_bKariten` (`Int32`); nếu `m_nPenStyle == 100` đọc thêm `code(i32), rot(d64), scale(d64)`.
- **`CDataMoji` (var):** `x1, y1, x2, y2` (`4 × double`) + `m_nMojiShu(i32)` + `sizeX, sizeY, kankaku, kakudo` (`4 × double`) + `CString font` + `CString text`.
- **`CDataSolid` (64B+):** 4 điểm (`8 × double`); nếu `m_nPenColor == 10` đọc thêm `rgbColor(i32)`.
- **`CDataBlock` (44B):** `px, py, sx, sy, rot` (`5 × double`) + `blockNum(i32)`.
- **`CDataSunpou` (inline, không có class tag con):**
  1. `CData` base (15B) + `CDataSen` (base 15B + 32B) + `CDataMoji` (base 15B + body).
  2. Nếu `ver >= 420`: `m_bSxfMode(u16)` + **`2 × CDataSen`** (mỗi cái base 15B + 32B) + **`4 × CDataTen`** (mỗi cái base 15B + body).

## 5. Tên Block (`CDataList`)
- Nằm cuối file sau marker `CDataList`.
- Mỗi tên block được lưu dạng `<tên>@@SfigorgFlag@@<digit>` bên trong `CString` (Shift-JIS).
