# Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-ghg-inventory-scope-1-2-3` | **Giấy phép:** MIT

Hướng dẫn thiết lập ranh giới tổ chức, nhận diện nguồn phát thải trực tiếp và gián tiếp (Scope 1, 2, 3), thu thập dữ liệu hoạt động, áp dụng hệ số phát thải chính thức và lập Báo cáo kiểm kê khí nhà kính theo ISO 14064-1:2018 và Nghị định 06/2022/NĐ-CP.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp thuộc danh mục cơ sở phải kiểm kê khí nhà kính bắt buộc theo Quyết định của Thủ tướng Chính phủ (tiêu thụ >= 1.000 TOE/năm hoặc phát thải >= 3.000 tấn CO2tđ/năm).
- Nhà máy chế biến nông sản, thực phẩm, dệt may, da giày cần lập Báo cáo kiểm kê KNK Scope 1-2-3 theo yêu cầu của nhãn hàng/khách hàng xuất khẩu (EU, Mỹ).
- Doanh nghiệp chuẩn bị dữ liệu nền (Base Year) để xây dựng lộ trình Net Zero hoặc đăng ký kiểm toán/thẩm định bên thứ ba theo ISO 14064-3.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-ghg-inventory-scope-1-2-3` để thực hiện: Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Tiêu chuẩn quốc tế ISO 14064-1:2018 (hoặc TCVN ISO 14064-1:2022) về Khí nhà kính - Phần 1: Quy định kỹ thuật và hướng dẫn ở cấp độ tổ chức để định lượng và báo cáo các phát thải và loại bỏ KNK.
- Nghị định 06/2022/NĐ-CP (sửa đổi bởi Nghị định 119/2025/NĐ-CP nếu áp dụng) quy định giảm nhẹ phát thải khí nhà kính và bảo vệ tầng ô-dôn.
- Thông tư 17/2022/TT-BTNMT và các thông tư chuyên ngành (Công Thương, NN&PTNT, Xây dựng, GTVT) về kỹ thuật đo đạc, báo cáo, thẩm định (MRV) và Quyết định 2626/QĐ-BTNMT về danh mục hệ số phát thải phục vụ kiểm kê KNK.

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
| **Ranh giới tổ chức & năm cơ sở** | Sơ đồ các nhà máy, trang trại, văn phòng thuộc quyền kiểm soát hoạt động hoặc kiểm soát tài chính; chọn năm cơ sở (Base Year). |
| **Dữ liệu Scope 1 (Trực tiếp)** | Hóa đơn nhiên liệu đốt cố định (than, dầu DO/FO, gas LPG, củi/biomass), nhiên liệu xe công ty (xăng, dầu diesel), lượng nạp bổ sung môi chất lạnh (R22, R410A, R134a), lượng phân bón/nước thải xử lý kỵ khí. |
| **Dữ liệu Scope 2 (Gián tiếp năng lượng)** | Hóa đơn tiền điện lưới quốc gia (kWh) hàng tháng của tất cả đồng hồ điện và lượng hơi nóng/khí nén mua ngoài (nếu có). |
| **Dữ liệu Scope 3 (Chuỗi giá trị)** | Dữ liệu nguyên vật liệu mua vào, vận tải thuê ngoài (tấn-km), xử lý chất thải rắn, đi lại nhân viên và sử dụng/thải bỏ sản phẩm (tùy mức độ trọng yếu). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Ranh giới tổ chức & năm cơ sở": "<Sơ đồ các nhà máy, trang trại, văn phòng thuộc q>",
  "Dữ liệu Scope 1 (Trực tiếp)": "<Hóa đơn nhiên liệu đốt cố định (than, dầu DO/FO,>",
  "Dữ liệu Scope 2 (Gián tiếp năng lượng)": "<Hóa đơn tiền điện lưới quốc gia (kWh) hàng tháng>",
  "Dữ liệu Scope 3 (Chuỗi giá trị)": "<Dữ liệu nguyên vật liệu mua vào, vận tải thuê ng>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định ranh giới tổ chức (Organizational) và ranh giới báo cáo (Reporting)
  - Lựa chọn phương pháp hợp nhất ranh giới tổ chức: Kiểm soát hoạt động (Operational Control - phổ biến nhất) hoặc Tỷ lệ vốn góp (Equity Share).
  - Phân loại nguồn phát thải theo 3 Scope (GHG Protocol) hoặc 6 Danh mục (Category 1-6 theo ISO 14064-1:2018) và lập tiêu chí đánh giá tính trọng yếu cho phát thải gián tiếp Scope 3.

### Bước 2: Thu thập Dữ liệu hoạt động (Activity Data - AD) và kiểm soát chất lượng
  - Thu thập hóa đơn, phiếu xuất kho nhiên liệu, hóa đơn điện, biên bản nạp gas máy lạnh và nhật ký vận hành lò hơi/hệ thống xử lý nước thải trong đủ 12 tháng.
  - Quy đổi toàn bộ dữ liệu về đơn vị chuẩn (lít, kg, tấn, kWh, m3) và gắn mã mức độ tin cậy của dữ liệu (hóa đơn đo đếm trực tiếp hay ước tính).

### Bước 3: Tra cứu Hệ số phát thải (Emission Factor - EF) và tính toán CO2tđ
  - Áp dụng hệ số phát thải lưới điện Việt Nam mới nhất do Bộ TN&MT công bố (tấn CO2/MWh) cho Scope 2, và hệ số IPCC 2006/2019 (hoặc Quyết định 2626/QĐ-BTNMT) cho nhiên liệu đốt Scope 1.
  - Áp dụng chỉ số Tiềm năng nóng lên toàn cầu (GWP - Global Warming Potential) từ báo cáo AR5 hoặc AR6 của IPCC để quy đổi CH4, N2O và các khí HFCs sang tấn CO2 tương đương (tCO2e).

### Bước 4: Đánh giá độ không chắc chắn (Uncertainty) và xử lý phát thải sinh học
  - Tách riêng phần phát thải CO2 từ đốt sinh khối/biomass (trấu, mùn cưa, củi) để báo cáo ở mục riêng (Biogenic CO2) theo ISO 14064-1, chỉ tính CH4 và N2O từ đốt sinh khối vào tổng Scope 1.
  - Đánh giá sai số của thiết bị đo và hệ số phát thải để tính độ không chắc chắn tổng thể của báo cáo.

### Bước 5: Lập Báo cáo kiểm kê KNK và chuẩn bị thẩm định (Verification)
  - Soạn Báo cáo kiểm kê KNK theo cấu trúc ISO 14064-1:2018 (hoặc Mẫu 06 Phụ lục II Nghị định 06/2022/NĐ-CP nếu nộp cổng quốc gia).
  - Lưu trữ toàn bộ file Excel tính toán (GHG Inventory Workbook) kèm hóa đơn gốc thành bộ hồ sơ MRV để đơn vị thẩm định độc lập kiểm tra.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Công thức cốt lõi: `Phát thải (tCO2e) = Dữ liệu hoạt động (AD) x Hệ số phát thải (EF) x GWP`.
- Quy tắc tính Scope 2 (Điện lưới): `tCO2e_Scope2 = Điện năng tiêu thụ (MWh) x Hệ số phát thải lưới điện Việt Nam (tCO2/MWh)` (tham chiếu công bố hàng năm của Cục Biến đổi khí hậu - Bộ TN&MT, khoảng ~0.65 - 0.72 tCO2/MWh tùy năm).
- Xử lý đốt sinh khối (Biomass): Theo ISO 14064-1:2018 và GHG Protocol, phát thải CO2 từ đốt nhiên liệu sinh học tái tạo (trấu, viên nén gỗ, biogas) bằng 0 trong tổng Scope 1 (nhưng phải báo cáo riêng dòng Biogenic CO2); phần CH4 và N2O vẫn phải tính vào Scope 1.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cộng nhầm phát thải CO2 từ đốt trấu/củi (Biomass) vào thẳng Scope 1 làm tăng vọt tổng phát thải, hoặc bỏ quên luôn cả CH4/N2O của lò đốt biomass.
- [!] Bỏ sót lượng gas lạnh (HFCs) nạp bù cho điều hòa, kho lạnh công nghiệp dù gas lạnh có GWP rất cao (ví dụ R404A có GWP gần 3.922 lần CO2).
- [!] Dùng hệ số phát thải lưới điện của nước ngoài (như Mỹ/EU) thay vì hệ số lưới điện Việt Nam do Bộ TN&MT công bố.

### Checklist đầu ra bắt buộc
- [ ] Bảng tính Kiểm kê KNK (GHG Calculation Workbook) tách rõ Scope 1, Scope 2 và các hạng mục Scope 3 trọng yếu
- [ ] Báo cáo Kiểm kê khí nhà kính chuẩn ISO 14064-1:2018 / Nghị định 06/2022/NĐ-CP
- [ ] Bảng tổng hợp Hệ số phát thải (EF) và GWP kèm nguồn trích dẫn chính thức
- [ ] Checklist hồ sơ minh chứng (Activity Data Evidence) phục vụ thẩm định bên thứ ba

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-ghg-inventory-scope-1-2-3.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-ghg-inventory-scope-1-2-3` (Windows) hoặc `~/.gemini/config/plugins/agr-ghg-inventory-scope-1-2-3` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-ghg-inventory-scope-1-2-3/` vào `.agents/skills/agr-ghg-inventory-scope-1-2-3` hoặc `.claude/skills/agr-ghg-inventory-scope-1-2-3`.

### Cấu trúc tệp trong Repository
```text
agr-ghg-inventory-scope-1-2-3/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-ghg-inventory-scope-1-2-3/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
