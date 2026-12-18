# Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Kho độc lập:** `vbc-official/reb-real-estate-transfer-tax-fees` | **Giấy phép:** MIT

Tính toán chính xác các khoản thuế, phí, lệ phí khi chuyển nhượng, tặng cho, thừa kế bất động sản và hướng dẫn quy trình kê khai nộp nghĩa vụ tài chính để sang tên Giấy chứng nhận.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi bên mua và bên bán cần dự toán tổng chi phí sang tên trước khi ký hợp đồng đặt cọc hoặc chuyển nhượng.
- Khi xác định trường hợp được miễn thuế TNCN và lệ phí trước bạ (tặng cho, thừa kế giữa người thân, hoặc chỉ có 01 nhà ở/đất ở duy nhất).
- Khi chuẩn bị hồ sơ kê khai nghĩa vụ tài chính tại Bộ phận Một cửa hoặc Văn phòng đăng ký đất đai.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `reb-real-estate-transfer-tax-fees` để thực hiện: Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thuế thu nhập cá nhân và Thông tư 111/2013/TT-BTC, Thông tư 92/2015/TT-BTC về thu nhập từ chuyển nhượng bất động sản.
- Nghị định 10/2022/NĐ-CP và Thông tư 13/2022/TT-BTC về Lệ phí trước bạ nhà đất.
- Thông tư 257/2016/TT-BTC quy định mức thu phí công chứng hợp đồng giao dịch tài sản và Thông tư 85/2019/TT-BTC về phí thẩm định hồ sơ.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hình thức giao dịch** | Chuyển nhượng mua bán, tặng cho hay thừa kế; mối quan hệ huyết thống/hôn nhân giữa các bên (nếu có). |
| **Giá trị giao dịch và bảng giá đất** | Giá ghi trên hợp đồng công chứng, diện tích đất, diện tích sàn nhà ở, cấp nhà và bảng giá đất do UBND cấp tỉnh ban hành. |
| **Tình trạng sở hữu nhà đất của bên bán** | Xác nhận bên bán có duy nhất 01 nhà ở/quyền sử dụng đất ở tại Việt Nam và thời gian sở hữu từ 183 ngày trở lên hay không. |
| **Thỏa thuận phân chia thuế phí** | Thỏa thuận trong hợp đồng về bên chịu thuế TNCN, lệ phí trước bạ, phí công chứng và phí thẩm định. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Hình thức giao dịch": "<Chuyển nhượng mua bán, tặng cho hay thừa kế; mối>",
  "Giá trị giao dịch và bảng giá đất": "<Giá ghi trên hợp đồng công chứng, diện tích đất,>",
  "Tình trạng sở hữu nhà đất của bên bán": "<Xác nhận bên bán có duy nhất 01 nhà ở/quyền sử d>",
  "Thỏa thuận phân chia thuế phí": "<Thỏa thuận trong hợp đồng về bên chịu thuế TNCN,>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện miễn thuế TNCN và miễn lệ phí trước bạ
  - Xét diện miễn thuế theo khoản 1 và khoản 4 Điều 4 Luật Thuế TNCN: giao dịch giữa vợ-chồng, cha mẹ-con cái, ông bà-cháu, anh chị em ruột.
  - Kiểm tra điều kiện miễn thuế trường hợp có duy nhất 01 nhà ở, quyền sử dụng đất ở (đứng tên tối thiểu 183 ngày, chuyển nhượng toàn bộ).

### Bước 2: Xác định giá tính thuế và tính Thuế TNCN (2%)
  - So sánh giá chuyển nhượng ghi trên hợp đồng công chứng với giá đất/nhà theo Bảng giá của UBND cấp tỉnh; lấy mức giá cao hơn làm căn cứ tính thuế.
  - Tính thuế TNCN bằng 2% x Giá tính thuế (hoặc 10% đối với phần giá trị vượt 10 triệu đồng nếu là nhận thừa kế, quà tặng không thuộc diện miễn).

### Bước 3: Tính Lệ phí trước bạ (0,5%) và các loại phí hành chính
  - Tính Lệ phí trước bạ = 0,5% x Giá tính lệ phí trước bạ (tối đa 500 triệu đồng/tài sản theo Nghị định 10/2022/NĐ-CP).
  - Tính Phí công chứng theo biểu lũy tiến giá trị tài sản tại Thông tư 257/2016/TT-BTC, cộng phí thẩm định hồ sơ và lệ phí cấp sổ mới.

### Bước 4: Chuẩn bị bộ hồ sơ kê khai thuế và đăng ký biến động
  - Chuẩn bị Tờ khai thuế TNCN (mẫu 03/BĐS-TNCN), Tờ khai lệ phí trước bạ (mẫu 01/LPTB), bản chính hợp đồng công chứng và bản sao GCN.
  - Nộp hồ sơ tại Văn phòng đăng ký đất đai/Bộ phận một cửa trong thời hạn 10 ngày (khai thuế) và 30 ngày (đăng ký biến động) kể từ ngày công chứng.

### Bước 5: Nhận thông báo thuế, nộp tiền vào NSNN và nhận Giấy chứng nhận
  - Kiểm tra kỹ thông tin diện tích, vị trí thửa đất và số tiền trên Thông báo thuế trước khi nộp.
  - Nộp tiền qua ngân hàng/kho bạc, nộp lại biên lai cho Văn phòng đăng ký đất đai để nhận GCN đã chỉnh lý hoặc cấp mới.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thuế TNCN chuyển nhượng BĐS = 2% x Max(Giá hợp đồng công chứng, Giá theo Bảng giá đất UBND tỉnh).
- Lệ phí trước bạ = 0,5% x Giá tính LPTB (nếu giá hợp đồng cao hơn giá UBND tỉnh thì tính theo giá hợp đồng; nếu thấp hơn thì tính theo giá UBND tỉnh).
- Miễn thuế TNCN nhà ở duy nhất đòi hỏi 3 điều kiện đồng thời: Chỉ có quyền sở hữu/sử dụng duy nhất 1 nhà ở hoặc 1 thửa đất ở tại thời điểm chuyển nhượng + Thời gian sở hữu >= 183 ngày + Chuyển nhượng toàn bộ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Hiểu nhầm tặng cho giữa anh chị em dâu/rể hoặc cô dì chú bác được miễn thuế TNCN và lệ phí trước bạ (thực tế chỉ miễn trong phạm vi quan hệ huyết thống/hôn nhân trực hệ quy định tại Luật).
- [!] Kê khai thiếu thời gian sở hữu 183 ngày hoặc chuyển nhượng một phần thửa đất nhưng vẫn khai miễn thuế nhà ở duy nhất, dẫn đến bị cơ quan thuế bác hồ sơ miễn.
- [!] Chậm nộp hồ sơ đăng ký biến động quá 30 ngày kể từ ngày công chứng dẫn đến bị xử phạt vi phạm hành chính về đất đai.

### Checklist đầu ra bắt buộc
- [ ] Bảng dự toán chi tiết Thuế TNCN, Lệ phí trước bạ, Phí công chứng và Phí sang tên.
- [ ] Bộ tờ khai thuế mẫu 03/BĐS-TNCN và 01/LPTB đã điền đầy đủ thông tin.
- [ ] Checklist hồ sơ chứng minh miễn thuế/miễn lệ phí (nếu thuộc diện miễn).
- [ ] Lộ trình 4 bước nộp hồ sơ, đóng thuế và nhận Giấy chứng nhận mới.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/reb-real-estate-transfer-tax-fees.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\reb-real-estate-transfer-tax-fees` (Windows) hoặc `~/.gemini/config/plugins/reb-real-estate-transfer-tax-fees` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/reb-real-estate-transfer-tax-fees/` vào `.agents/skills/reb-real-estate-transfer-tax-fees` hoặc `.claude/skills/reb-real-estate-transfer-tax-fees`.

### Cấu trúc tệp trong Repository
```text
reb-real-estate-transfer-tax-fees/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/reb-real-estate-transfer-tax-fees/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
