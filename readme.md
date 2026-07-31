# Portfolio Project: Global Electronics Retail Analytics — SLA Performance & Store Space Efficiency

## 1. Executive Summary & Strategic Insights (Tóm tắt & Giải pháp chiến lược)

**[English Version]**
This analytical portfolio project evaluates multi-channel retail operations, customer cohort retention, and physical store space efficiency across **62,884 transactions ($55.75M USD Total Revenue)** from a global electronics retailer operating in 8 countries (2018–2020). By integrating multi-currency FX normalization and SQL-based ELT modeling, the analysis identifies critical SLA bottlenecks and capital allocation inefficiencies.

*   **Key Insight 1 (SLA Disparity & Revenue at Risk):** Canada exhibits the highest online delivery delayed rate (**11.41%**), driven by local logistics bottlenecks. However, the **United States** represents the largest financial exposure, with **$558,612 in revenue at risk** across 592 delayed orders (delays stretching up to 17 days).
*   **Key Insight 2 (Longitudinal Cohort Churn):** The 2018 customer cohort ($N = 3,104$) experienced a sharp retention drop to **44.81% in Year 1 (2019)** and **27.29% in Year 2 (2020)**—a cumulative 24-month churn rate of **72.71%**. Interestingly, all historical cohorts (2016–2019) converged to a narrow retention band of **25%–27% in 2020**, indicating a macro-level shift rather than isolated CRM failures.
*   **Key Insight 3 (Space Efficiency Dichotomy):** The **United States ($109.24/m²)** and **France ($108.79/m²)** lead global retail efficiency. France proves that **compact boutique stores (~341 m²/store)** can match the revenue density of massive flagship networks. Conversely, **Australia ($34.56/m²)** severely underperforms, wasting leasing capital on oversized store footprints (~1,543 m²/store).

> **Strategic Recommendations:**
> 1. **Logistics & SLA Remediation:** Conduct an immediate 3PL carrier audit in Canada to reduce lead-time variance. Simultaneously, deploy priority automated routing for US orders exceeding $1,000 to safeguard high-value revenue.
> 2. **Proactive Churn Mitigation:** Launch an automated VIP re-engagement loyalty campaign at Month 9 to bridge the ~55% customer drop-off between Year 1 and Year 2.
> 3. **Asset-Light Optimization:** Immediately halt large-format store expansion in Australia and execute a footprint downsizing audit. Transition future European expansions toward the high-efficiency French boutique store layout.

**[Vietnamese Version]**
Dự án phân tích danh mục này đánh giá vận hành bán lẻ đa kênh, tỷ lệ giữ chân khách hàng (Cohort Retention) và hiệu suất không gian cửa hàng vật lý trên **62.884 giao dịch (55,75 triệu USD Doanh thu)** của một chuỗi bán lẻ điện tử toàn cầu tại 8 quốc gia (2018–2020). Thông qua chuẩn hóa tỷ giá ngoại tệ (FX) và mô hình hóa dữ liệu ELT bằng SQL, dự án chỉ ra các nút thắt SLA và sự lãng phí phân bổ vốn.

*   **Phát hiện 1 (Bất đối xứng SLA & Rủi ro tài chính):** Canada có tỷ lệ giao trễ Online cao nhất (**11,41%**) do hạn chế logistics nội địa. Tuy nhiên, **Mỹ** mới là thị trường có rủi ro tài chính lớn nhất với **558.612 USD doanh thu bị ảnh hưởng** trên 592 đơn trễ (độ trễ lên tới 17 ngày).
*   **Phát hiện 2 (Sụt giảm Cohort dài hạn):** Nhóm khách hàng mới năm 2018 ($N = 3.104$) có tỷ lệ quay lại giảm mạnh xuống **44,81% vào năm 2019** và **27,29% vào năm 2020** — tỷ lệ rời bỏ lũy kế sau 2 năm là **72,71%**. Đáng chú ý, tất cả các Cohort lịch sử đều hội tụ về ngưỡng **25%–27% vào năm 2020**, chứng tỏ tác động vĩ mô thay vì lỗi CRM cục bộ.
*   **Phát hiện 3 (Nghịch lý Hiệu suất mặt bằng):** **Mỹ (109,24 USD/m²)** và **Pháp (108,79 USD/m²)** dẫn đầu hiệu suất toàn cầu. Pháp chứng minh mô hình **cửa hàng nhỏ gọn (Boutique ~341 m²/cửa hàng)** có thể đạt mật độ doanh thu ngang ngửa mạng lưới Flagship lớn. Ngược lại, **Úc (34,56 USD/m²)** đứng cuối bảng, lãng phí chi phí thuê mặt bằng cho các cửa hàng quá khổ (~1.543 m²/cửa hàng).

> **Giải pháp đề xuất:**
> 1. **Tối ưu Logistics & SLA:** Kiểm toán các đối tác vận chuyển 3PL tại Canada để giảm sai lệch lead-time. Đồng thời áp dụng phân luồng ưu tiên cho đơn hàng Mỹ trên 1.000 USD để bảo vệ dòng tiền lớn.
> 2. **Chống rời bỏ chủ động:** Triển khai chiến dịch chăm sóc khách hàng VIP tự động vào tháng thứ 9 nhằm ngăn chặn mức sụt giảm ~55% giữa Năm 1 và Năm 2.
> 3. **Tối ưu hóa tài sản nhẹ (Asset-Light):** Dừng mở rộng cửa hàng quy mô lớn tại Úc và thực hiện thu hẹp diện tích sàn (Downsizing). Ưu tiên mô hình cửa hàng Boutique nhỏ gọn theo chuẩn Pháp cho các kế hoạch mở rộng tại châu Âu.

---
### Interactive Dashboard
[🔗 Click here to view the Interactive Web Dashboard](https://puhccc.github.io/Retails-Analyst_Dashboard/)
---

## 2. Business Context (Bối cảnh dự án)
Dự án tập trung giải quyết bài toán tối ưu hóa vận hành và hiệu quả sử dụng vốn của chuỗi bán lẻ điện tử toàn cầu (Global Electronics Retailer). Trong bối cảnh chi phí logistics tăng cao và biến động chu kỳ tiêu dùng, doanh nghiệp cần kết hợp phân tích đa hướng: chất lượng giao hàng (SLA), giá trị vòng đời khách hàng (Retention) và hiệu suất tài sản vật lý ($/m²$).

## 3. Business Questions (Câu hỏi cốt lõi)
1.  **Logistics & SLA Compliance:** Thị trường nào đang gặp tình trạng trễ hạn giao hàng nghiêm trọng nhất, và quy mô doanh thu chịu rủi ro (Revenue at Risk) là bao nhiêu?
2.  **Customer Cohort & Churn:** Tỷ lệ giữ chân khách hàng theo năm mua đầu tiên (Cohort Year) biến động ra sao? Khách hàng rời bỏ do dịch vụ hay do xu hướng vĩ mô?
3.  **Store Space Efficiency:** Mô hình cửa hàng lớn (Flagship) hay cửa hàng nhỏ gọn (Boutique) tạo ra hiệu suất doanh thu trên mỗi mét vuông ($/m²$) tốt hơn?

## 4. Methodology & Mathematical Formulas (Mô hình Toán học & Kỹ thuật)

### 4.1. Spatial Revenue Density (Hiệu suất không gian sàn)
Đo lường năng lực tạo doanh thu USD trên mỗi mét vuông diện tích cửa hàng vật lý tại thời điểm $t$:

$$\text{Space Efficiency}_{i, t} = \frac{\sum \text{Gross Revenue USD}_{i, t}}{\text{Total Square Meters}_i}$$

### 4.2. Cohort Retention Rate (Tỷ lệ giữ chân Cohort)
Đo lường tỷ lệ khách hàng phát sinh giao dịch lặp lại sau $k$ năm kể từ năm gia nhập đầu tiên ($t_0$):

$$\text{Retention Rate}_{t_0 + k} = \left( \frac{N_{\text{Active Customers}, t_0 + k}}{N_{\text{Total Customers}, t_0}} \right) \times 100\%$$

## 5. Data Pipeline & ELT Architecture (Nhật ký xử lý dữ liệu)
*   **Quy mô dữ liệu:** 5 bảng quan hệ (`Customers`, `Products`, `Stores`, `Exchange_Rates`, `Sales`) với tổng cộng **62.884 giao dịch bán lẻ**.
*   **Xử lý (Python, SQLite DDL & Advanced SQL View):**
    *   **Defensive Python Pipeline:** Viết script `pandas` tự động chuẩn hóa định dạng ngày tháng về chuẩn ISO 8601 (`YYYY-MM-DD`) trước khi nạp vào SQLite, ngăn ngừa lỗi `NULL` khi trừ thời gian.
    *   **Multi-Currency Normalization:** Xây dựng ELT View (`v_sales_financial_cleaned`) liên kết bảng tỷ giá (`exchange_rates`) theo cấu trúc composite key `(Order Date, Currency Code)`, quy đổi chính xác doanh thu ngoại tệ (EUR, AUD, GBP, CAD) về chuẩn USD.
    *   **String Cleansing & Silent Bug Fix:** Lọc bỏ ký tự tiền tệ (`$` và `,`) trong giá vốn và giá bán bằng cú pháp `CAST(REPLACE(...) AS REAL)` để tránh lỗi tính toán sai lệch giá trị về `0`.
    *   **Star Schema Relationship:** Thiết lập mô hình dữ liệu quan hệ hoàn chỉnh với 0% khóa ngoại bị mồ côi (Orphan Records = 0).

## 6. Dashboard Screenshots
![Power BI One-Page Dashboard](Dashboard_final.png)

### Country-level SLA & Revenue at Risk
![SLA Performance](Chart1_SLA_Logistics.png)

### Retail Space Efficiency Benchmark ($/m²)
![Space Efficiency](Chart2_Space_Efficiency.png)