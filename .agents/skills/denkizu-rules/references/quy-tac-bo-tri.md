# Thiết kế điện trên mặt bằng nhà ở

Ký hiệu nguồn:
- Không đánh dấu: rule gốc của người thiết kế.
- **[BV]**: suy ra từ bản vẽ mẫu, áp dụng làm mặc định và ghi vào mục "Giả định" khi trả kết quả.

## 0. Thông tin đầu vào

Xác định trước khi bố trí. Nếu bản vẽ không thể hiện thì hỏi, không tự đoán.

| Thông tin | Giá trị | Ảnh hưởng |
|---|---|---|
| Loại nhà | PS / LS | Đèn ở LD và bếp |
| Khu vực | Tokyo / khác | Công tắc SB, hộp EV |
| Số tầng | 2 / 3 | Ổ cắm HALL, công tắc cầu thang |
| Tầng PH | có / không | HALL PH, ROOF BALCONY |

Đọc tất cả các tầng cùng lúc, vì cầu thang và ổ cắm HALL phụ thuộc lẫn nhau giữa các tầng.

## 1. Ký hiệu

Hình chuẩn nằm trong `../assets/`. Mở đúng ảnh trước khi vẽ và dùng đúng hình, đúng hướng trong đó.

| Ảnh | Nội dung |
|---|---|
| `ngoai-nha-cong-tac.png` | POST, gas, GARAGE, PORCH, cách xếp công tắc |
| `cau-thang-ban-cong.png` | Cầu thang, vạch dây, ban công |
| `lav.png`, `pr.png`, `ub.png` | Khu vệ sinh |
| `bep-1.png`, `bep-2.png` | Bếp |
| `br-sr.png`, `ldk.png` | Phòng ngủ, LDK |

| Ký hiệu / nhãn | Hình | Ý nghĩa |
|---|---|---|
| ◎ (có hoặc không có chấm tâm) | 2 vòng tròn | Downlight âm trần, hai kiểu là một loại |
| Vòng tròn có ( • ) | | Đèn móc treo trần (引掛シーリング) |
| Bracket | tròn lớn, tô sọc một nửa | Đèn gắn tường |
| 外 / センサー | | Đèn ngoài trời / có cảm biến |
| ● / ● 3 / ● 4 | tròn đặc nhỏ | Công tắc 1 chiều / 2 chiều / đảo chiều |
| ● P | | Công tắc đèn báo, cho đèn ngoài trời |
| 2 / 2E / 2WPE | tròn, nửa sọc | Ổ đôi / có tiếp địa / chống nước có tiếp địa |
| 洗2E, 調2E | vòng tròn kép | Ổ máy giặt, ổ công suất lớn |
| 洗面, レンジフード | nét đứt | Ổ lavabo, ổ máy hút mùi |
| 食洗 | vòng kép nét đứt | Ổ máy rửa bát |
| AC / AC 200V | vòng tròn kép | Ổ máy lạnh |
| TV / 空 | | Ổ TV / ống chờ |
| Chữ T trong vòng kép | | Màn hình camera chuông cửa |
| POST | | Cụm hộp thư và chuông cửa |
| Hộp có vạch và vòng tròn nhỏ | chữ nhật | Gas |
| R / BR | ô vuông có chữ | Điều khiển nước nóng / điều khiển phòng tắm |
| SB, EV用 | | Công tắc SB, hộp chờ EV (Tokyo) |

Không vẽ thêm đầu báo khói (煙) và đầu báo nhiệt (熱): đã có trên nền kiến trúc [BV].

## 2. Nguyên tắc chung

**Vị trí công tắc**

| Phòng | Vị trí ưu tiên |
|---|---|
| LAV, PR | Ngoài phòng, phía HALL |
| SR, BR | Bên trong chính phòng đó |
| Còn lại | Phía HALL và phía tay nắm cửa |

- Trong phòng cũng ưu tiên phía tay nắm cửa. Không đặt sau cánh cửa khi mở [BV].
- **Không đặt công tắc ở trụ (giao điểm của tường).** Dịch dọc theo đoạn tường phẳng ra khỏi trụ.
- Có thể có ngoại lệ khi mặt bằng không cho phép (không đủ tường, vướng cửa). Khi đó chọn vị trí hợp lý nhất và ghi lý do vào "Cần xác nhận".

**Hướng ký hiệu (bắt buộc)**
- Ổ cắm, thiết bị và đèn gắn tường đặt sát tường.
- Nửa tô sọc là "phía tường": quay về tường, các sọc song song với tường.

| Tường ở | Nửa sọc ở | Sọc | Nhãn đặt ở |
|---|---|---|---|
| Trên | trên | ngang | dưới |
| Dưới | dưới | ngang | trên |
| Trái | trái | dọc | phải |
| Phải | phải | dọc | trái |

- Bộ nhiều ổ xếp từ tường vào trong phòng (vuông góc với tường), ổ **2** luôn sát tường: `tường - 2 - AC` và `tường - 2 - TV - 空`. Nhãn của bộ đặt cạnh từng ký hiệu như trong ảnh mẫu.

**Nhóm công tắc**
- Mỗi nhóm đèn điều khiển riêng có 1 công tắc.
- 2-3 công tắc cùng vị trí: xếp thành một hàng dọc theo tường.
- 4 công tắc: xếp 2-2.

**Đèn và dây**
- Đèn cùng nhóm thẳng hàng, cách đều, đặt theo tâm không gian sử dụng [BV].
- Dây đi trên trần: nối thẳng, ngắn gọn, **không men theo tường**. Khi cần đổi hướng thì gấp khúc vuông góc, bo góc [BV].
- Ngoại lệ: dây cầu thang đi dọc theo cầu thang (mục 4).

## 3. Ngoài nhà

**給湯器 (máy nước nóng)**
- Đặt ngoài nhà, ngay tại 給湯器: 1 ổ 2WPE, kèm ký hiệu gas vẽ cạnh ổ (xem `ngoai-nha-cong-tac.png`).

**POST**
- Đặt ở tường ngoài mặt tiền, gần lối vào chính (主要出入口).

**GARAGE**
- 1-2 downlight 外.
- 1 công tắc P, đặt tại cụm công tắc ENT.

**PORCH**
- 1 downlight 外 có センサー.
- 1 công tắc P, đặt tại cụm công tắc ENT [BV].

## 4. Sảnh, hành lang, cầu thang

**ENT**
- 1 downlight.
- Cụm công tắc đặt ở bậc cấp giao giữa ENT và HALL, gồm công tắc của các đèn GARAGE, PORCH, ENT, HALL tầng 1.

**HALL**
- 1-3 downlight tùy chiều dài. HALL kéo dài thì bố trí 2-3 đèn thẳng hàng.
- HALL có từ 2 lối tiếp cận (ENT, cuối hành lang, LDK, cầu thang) thì dùng công tắc 2 chiều hoặc đảo chiều [BV].
- Ổ cắm đôi (2):

| Nhà | Vị trí |
|---|---|
| 2 tầng | HALL tầng 1 |
| 3 tầng | HALL tầng 1 và tầng 3 |
| Có PH | Thêm ở HALL PH |

**STA (cầu thang)**

Mỗi đoạn thang nối tầng N với tầng N+1 gồm:

| Mặt bằng | Thiết bị | Dây |
|---|---|---|
| Tầng N (đi lên) | 1 công tắc 2 chiều ở chân thang | Đường dây có mũi tên, đi dọc theo cầu thang, ghi **(N+1)Fへ** |
| Tầng N+1 (đi xuống) | 1 đèn gắn tường chiếu xuống thang, 1 công tắc 2 chiều | Nối đèn với công tắc, thông với công tắc tầng dưới, ghi **NFへ** |

- Bắt buộc ghi rõ đi lên hay xuống tầng nào: 1Fへ, 2Fへ, 3Fへ, PHFへ.
- Đèn và 2 công tắc phải khớp nhau giữa hai mặt bằng.

## 5. Khu vệ sinh

**LAV / TOILET / WC**
- 1 downlight. **Nếu LAV nằm dưới STA (cầu thang): bắt buộc dùng đèn gắn tường thay downlight**, đặt sát tường, nửa sọc quay về tường. Kiểm tra bằng cách đối chiếu vị trí LAV với cầu thang trên mặt bằng.
- 1 công tắc, ưu tiên ngoài phòng phía HALL.
- 1 ổ 2E.

**PR**
- 2 downlight thẳng hàng: 1 cho lavabo, 1 cho máy giặt. Phòng nhỏ chỉ đủ một vị trí thì 1 đèn [BV].
- 1 công tắc, ưu tiên ngoài phòng phía HALL.
- Ổ máy giặt 洗2E. Ổ lavabo 洗面.
- 1 BR, kèm 1 công tắc cạnh nó.
- Máy giặt nằm ngoài PR (ví dụ góc WM trên tầng ngủ) vẫn có ổ 洗2E [BV].

**UB**
- Công tắc của đèn UB đặt cạnh ô BR (xem `ub.png`).
- Ô vuông gạch chéo trên trần nối về BR ở PR.
- 1 đèn gắn tường, nối với công tắc đi kèm BR.

## 6. Phòng ở

**SR / BR (phòng ngủ)**
- 1 đèn móc treo trần ở giữa phòng.
- 1 công tắc trong phòng, cạnh cửa, phía tay nắm.
- Bộ AC: ổ AC và ổ 2, đặt trong khung chữ nhật "AC".
- Bộ TV: ổ 2 và TV.

**LD / LDK**

Số đèn móc treo (引掛シーリング) phụ thuộc độ lớn của vùng LD (LDK trừ phần bếp):
1. Thử đặt 1 đèn ở trọng tâm vùng LD.
2. Nếu 1 đèn quá nhỏ so với phòng (các góc xa, không đủ sáng) thì chia LD làm 2 phần và đặt mỗi đèn ở trọng tâm một phần.
- Tham khảo từ bản mẫu [BV]: LDK khoảng 20-29 m² đều dùng 2 đèn. Chưa có ngưỡng chính thức, ghi lựa chọn vào "Cần xác nhận".

4 downlight:
- Nhà PS, LD 2 đèn: 4 downlight bao quanh đèn móc treo **xa bếp**.
- Nhà PS, LD 1 đèn: 4 downlight bao quanh chính đèn đó.
- Nhà LS: không lắp 4 downlight này.
- Ngoại lệ: `仮図CB` hoặc mặt bằng chỉ rõ chỗ bàn ăn thì đặt theo đó.

- Công tắc: tách riêng từng đèn móc treo và nhóm 4 downlight.
- Bộ AC riêng cho LD: ổ AC 200V và ổ 2.
- Bộ TV riêng cho LD: ổ 2, TV, 空.
- 1 màn hình camera (chữ T) cạnh cụm công tắc.

## 7. Bếp (K)

**Đèn**
- Dải 2 downlight trên quầy bếp.
- Lối đi nấu ăn: nhà PS dùng dải 3 downlight; nhà LS dùng 1 đèn móc treo trần.
- 2 công tắc cho 2 nhóm đèn, đặt cạnh nhau ở lối vào bếp.
- 1 bộ R cạnh cụm công tắc.
- Bếp gas: ký hiệu gas và ổ レンジフード theo `bep-1.png` [BV].

**Ổ cắm**

| Nhãn | Dùng cho | Cao độ | Vị trí |
|---|---|---|---|
| 冷2E | Tủ lạnh | H=2000 | Sau vị trí RF |
| 調2E | Thiết bị công suất lớn | H=1200 | Tường lối đi, gần tủ lạnh |
| 2 (không phải 2E) | Mặt quầy (カウンター上) | H=985 | Cạnh chậu rửa |
| レンジフード | Máy hút mùi | theo thiết bị | Phía trên bếp nấu |
| 食洗 (nét đứt) | Máy rửa bát [BV] | theo thiết bị | Dưới quầy |

## 8. Tầng PH và ROOF BALCONY

Áp dụng cho sân thượng có cửa đi ra từ PH [BV]:
- 1 đèn gắn tường 外, H=2000, cạnh cửa ra.
- 1 ổ 2WPE ngoài trời.
- 1 công tắc P đặt trong nhà, cạnh cửa.
- HALL PH: 1 downlight, công tắc, ổ 2.

Ban công nhỏ gắn với phòng ngủ: không bố trí [BV].

## 9. Không gian không bố trí [BV]

CLO, WIC, STO (内部造作なし), DS: không đèn, không ổ cắm, trừ khi có yêu cầu.

## 10. Công tắc nhiều chiều và đường dây

| Số nơi điều khiển | Công tắc | Ký hiệu trên dây |
|---|---|---|
| 1 | 1 chiều, không ghi số | không |
| 2 | 2 công tắc số 3 | /// |
| 3 | 2 đầu số 3, công tắc còn lại số 4 (cái gần cầu thang) | //// ở đoạn đảo chiều |

Ghi ký hiệu vạch trên cả đoạn dây đèn - đèn và đèn - công tắc.

## 11. Quy định Tokyo

- Sảnh vào: công tắc SB, FL+1400, đặt trong cụm công tắc ENT.
- Tường ngoài: hộp EV用, H=基礎天端+900.
- Nối dây từ SB đến EV用.

## 12. Quy trình thực hiện

1. Xác định thông tin ở mục 0.
2. Liệt kê phòng của từng tầng.
3. Đặt đèn theo từng phòng.
4. Đặt công tắc, xác định 1 chiều / 2 chiều / đảo chiều.
5. Đặt ổ cắm và thiết bị.
6. Đi dây, ghi vạch ///, ////.
7. Ghép cầu thang giữa các tầng.
8. Tự kiểm tra theo mục 13.

**Đầu ra:** bảng theo từng tầng với các cột Phòng, Thiết bị, Nhãn, Số lượng, Vị trí, Cao độ, Nối với. Nếu có công cụ vẽ trên file CAD thì vẽ thêm lên layer điện riêng, màu đỏ, không sửa nền kiến trúc. Cuối bảng ghi "Giả định" và "Cần xác nhận".

## 13. Checklist

- [ ] Mọi đèn đều nối tới ít nhất 1 công tắc.
- [ ] Mọi công tắc đều nối tới đèn hoặc thiết bị.
- [ ] Công tắc số 3 đi theo cặp; số 4 chỉ xuất hiện giữa 2 công tắc số 3.
- [ ] Không công tắc nào nằm ở trụ / giao điểm tường.
- [ ] Công tắc LAV, PR ở phía HALL; công tắc SR, BR ở trong phòng. Ngoại lệ có ghi lý do.
- [ ] Nửa sọc của mọi ổ cắm, thiết bị quay đúng về phía tường.
- [ ] Dây không men theo tường (trừ dây cầu thang).
- [ ] Mỗi đoạn thang: tầng dưới có công tắc và mũi tên lên, tầng trên có đèn và công tắc, đủ ghi chú NFへ.
- [ ] LAV nằm dưới cầu thang dùng đèn gắn tường.
- [ ] Ổ mặt quầy bếp ghi 2, không ghi 2E.
- [ ] Đèn ngoài trời dùng công tắc P.
- [ ] Ổ cắm HALL đúng tầng theo số tầng.
- [ ] Đúng khác biệt PS / LS ở LD và bếp.
- [ ] Nhà ở Tokyo có đủ SB và EV用.
- [ ] Dây cầu thang khớp giữa các tầng.
