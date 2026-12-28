# PLAN - camcad: làm điện tự động theo từng phòng

Nguyên tắc: làm từng bước nhỏ, mỗi bước mở được bằng Jw_cad để kiểm tra, đạt rồi mới sang bước sau.

## 1. Luồng app

1. Chọn file A-03 (`.jww`).
2. Chọn file `仮図CB` (`.pdf`) nếu có.
3. Chọn vị trí lưu (mặc định cùng thư mục A-03), nhập mã công trình.
4. App copy thành `Z【電気図】<mã>.jww`, đổi tiêu đề, chuyển nền về F/F.
5. App đọc mặt bằng và hiện **danh sách phòng theo tầng**.
6. Người dùng **tích chọn 1-n phòng** (có "Chọn tất cả").
7. App làm điện cho các phòng đã chọn ở 0/0, màu đỏ.
8. App báo cáo: đã đặt gì, giả định gì, cần kiểm tra gì.

Ví dụ màn hình chọn phòng:

```
1F  [x] LAV    [ ] PR    [ ] UB    [x] BR-1   [ ] HALL   [ ] ENT
2F  [ ] LD     [ ] K     [ ] LAV
3F  [x] BR-2   [ ] BR-3  [ ] HALL
STA [ ] 1F-2F  [ ] 2F-3F
```

## 2. Quy tắc khi chỉ chọn một số phòng

- **Phòng được chọn gồm mọi thiết bị của phòng đó**, kể cả thiết bị nằm ngoài phòng (công tắc LAV, PR đặt ở HALL).
- **Đọc toàn bộ mặt bằng** dù chỉ chọn 1 phòng, để biết cửa, trụ, cầu thang và phòng bên cạnh.
- **Phòng liên kết** được app tự nhắc tích thêm:
  - PR và UB (chung BR).
  - ENT với PORCH, GARAGE, HALL 1F (chung cụm công tắc).
  - Cầu thang: luôn làm theo cặp hai tầng.
- **Chạy lại:** mỗi lần tạo từ bản copy sạch, không vẽ chồng lên kết quả cũ. Phần sửa tay trên file cũ phải được lưu riêng, không ghi đè.
- **Nhận diện phòng sai hoặc thiếu:** cho người dùng sửa tên, hoặc tự khoanh vùng phòng.

## 3. Các giai đoạn

| GĐ | Việc làm | Đạt khi |
|---|---|---|
| 0 | Gom dữ liệu: 5-10 cặp A-03 và Z hoàn thiện, file Pattern. Gộp rule vào repo | Đủ cặp 2 tầng, 3 tầng, có PH |
| 1 | Copy, đổi tên, đổi tiêu đề, chuyển nền về F/F | Jw_cad mở được, hình không đổi, 0/0 trống |
| 2 | Thử ghi 1 ký hiệu, 1 block, 1 đường dây bo góc vào 0/0 | Jw_cad mở, sửa, lưu lại bình thường |
| 3 | Nhận diện tầng, tên phòng, hiện danh sách tích chọn | Đúng tên và tầng trên các file mẫu |
| 4 | Nhận diện ranh giới phòng, cửa, tay nắm, trụ | Xem được lớp đánh dấu đè lên mặt bằng |
| 5 | Làm điện lần lượt theo mục 4 | Đạt tiêu chí mục 5 |
| 6 | Đọc yêu cầu từ `仮図CB` | Yêu cầu được liệt kê cho người dùng duyệt trước khi vẽ |
| 7 | Xuất PDF sau khi người dùng xác nhận | Điện đỏ, nền đen trắng |

Các điểm xác nhận giữ nguyên: trước khi xóa bảng tính góc và trước khi xuất PDF.

**GĐ 2 là điểm quyết định.** Nếu ghi trực tiếp file `.jww` không ổn định, chuyển sang 外部変形 và xem lại bước 4-7 của luồng app.

## 4. Thứ tự phòng ở GĐ 5

| Đợt | Phòng | Kiểm tra được gì |
|---|---|---|
| 5.1 | LAV | Đèn, công tắc ngoài HALL, ổ 2E, trường hợp dưới cầu thang |
| 5.2 | BR, SR | Công tắc trong phòng, hướng ổ AC và TV |
| 5.3 | PR, UB | Liên kết hai phòng, nhận diện lavabo và WM |
| 5.4 | ENT, PORCH, GARAGE | Cụm công tắc, công tắc P, SB và EV (Tokyo) |
| 5.5 | HALL | Công tắc 2 chiều, ổ cắm theo tầng |
| 5.6 | STA | Ghép hai tầng |
| 5.7 | LD | PS/LS |
| 5.8 | K | Nhiều thiết bị và cao độ |
| 5.9 | PH, ROOF BALCONY, POST, 給湯器 | Ngoài trời |

## 5. Cách test và tối ưu

Mỗi phòng so với bản vẽ hoàn thiện theo 4 tiêu chí:

1. Đủ và đúng loại thiết bị.
2. Không vi phạm quy tắc cứng (trụ, sau cửa, hướng nửa sọc, sai layer).
3. Vị trí lệch trong ngưỡng cho phép (đề xuất ban đầu: 200 mm thực tế, chỉnh sau khi test).
4. Dây nối đúng.

Ghi kết quả vào bảng: `file | phòng | tiêu chí sai | nguyên nhân | cách sửa`.

Phân loại nguyên nhân để sửa đúng chỗ: **đọc mặt bằng**, **rule**, **quyết định của AI**, hoặc **code vẽ**.

Sau mỗi lần sửa, chạy lại toàn bộ phòng đã đạt. Giữ riêng 2-3 căn không dùng khi chỉnh rule, chỉ để chấm điểm.

## 6. Còn chờ chốt

- [ ] Ngưỡng LD lớn và nhỏ: thống kê diện tích, hình dạng và số đèn từ 20 bản vẽ hoàn thiện (làm ở GĐ 0).
- [ ] Khoảng cách công tắc tới khung cửa, downlight tới tường.

## 7. Đã chốt thêm

- Đèn LD: phòng nhỏ 1 đèn móc treo; 1 đèn không đủ thì chia phòng 2 phần, đặt 2 đèn. Đèn đặt tại trọng tâm.
- LDK là một phòng gồm K (nấu ăn) và LD (ngồi ăn, nghỉ ngơi).
- Nhà PS: LD 2 đèn thì 4 downlight quanh đèn xa bếp; LD 1 đèn thì quanh đèn đó. Nhà LS: không có. `仮図CB` hoặc mặt bằng chỉ rõ bàn ăn thì theo đó.
- Ngôn ngữ app: C# (parser hiện có đã viết bằng C#).
