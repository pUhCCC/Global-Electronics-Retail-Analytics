-- ============================================================================
-- KIỂM TRA THÀNH QUẢ: XEM TỔNG QUAN HIỆU QUẢ KINH DOANH & SLA
-- ============================================================================

SELECT 
    SLA_Status,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Gross_Revenue_USD) / 1000000, 2) AS Revenue_Million_USD,
    ROUND(SUM(Gross_Margin_USD) / 1000000, 2) AS Margin_Million_USD,
    ROUND(AVG(Margin_Pct), 2) AS Avg_Margin_Pct,
    ROUND(AVG(Lead_Time_Days), 1) AS Avg_Lead_Time_Days,
    MAX(Lead_Time_Days) AS Max_Delay_Days
FROM v_sales_financial_cleaned
GROUP BY SLA_Status
ORDER BY Revenue_Million_USD DESC;

-- ============================================================================
-- BÀI TOÁN 1: PHÂN TÍCH LOGISTICS & SLA THEO QUỐC GIA (DESTINATION COUNTRY)
-- Mục đích: Tìm ra thị trường có tỷ lệ trễ hẹn cao nhất và thời gian giao chậm nhất
-- ============================================================================

SELECT 
    c.Country AS Destination_Country,
    COUNT(v.[Order Number]) AS Total_Online_Orders,
    
    -- Đếm số đơn đúng hạn vs trễ hạn
    SUM(CASE WHEN v.SLA_Status = 'On-Time Delivery' THEN 1 ELSE 0 END) AS On_Time_Orders,
    SUM(CASE WHEN v.SLA_Status = 'Delayed (>7 Days)' THEN 1 ELSE 0 END) AS Delayed_Orders,
    
    -- Tính tỷ lệ trễ hạn (%)
    ROUND(SUM(CASE WHEN v.SLA_Status = 'Delayed (>7 Days)' THEN 1 ELSE 0 END) * 100.0 / COUNT(v.[Order Number]), 2) AS Delayed_Rate_Pct,
    
    -- Thời gian giao hàng trung bình và tối đa (Ngày)
    ROUND(AVG(v.Lead_Time_Days), 1) AS Avg_Lead_Time_Days,
    MAX(v.Lead_Time_Days) AS Max_Delay_Days,
    
    -- Tổng doanh thu bị ảnh hưởng bởi đơn trễ (USD)
    ROUND(SUM(CASE WHEN v.SLA_Status = 'Delayed (>7 Days)' THEN v.Gross_Revenue_USD ELSE 0 END), 2) AS Delayed_Revenue_USD

FROM v_sales_financial_cleaned v
LEFT JOIN customers c ON v.CustomerKey = c.CustomerKey
WHERE v.SLA_Status != 'In-Store Purchase'  -- Lọc bỏ đơn mua tại quầy, chỉ phân tích đơn giao tận nhà
GROUP BY c.Country
ORDER BY Delayed_Rate_Pct DESC;

-- ============================================================================
-- BÀI TOÁN 2: PHÂN TÍCH COHORT & TỶ LỆ GIỮ CHÂN KHÁCH HÀNG (RETENTION / CHURN)
-- Mục đích: Theo dõi hành vi mua lặp lại của nhóm khách hàng qua các năm
-- ============================================================================

WITH customer_cohort AS (
    -- BƯỚC 1: Tìm năm mua hàng ĐẦU TIÊN của mỗi khách hàng (Cohort Year)
    SELECT 
        CustomerKey,
        strftime('%Y', MIN([Order Date])) AS Cohort_Year
    FROM v_sales_financial_cleaned
    GROUP BY CustomerKey
),
customer_yearly_activity AS (
    -- BƯỚC 2: Liệt kê các năm có phát sinh giao dịch thành công của từng khách hàng
    SELECT DISTINCT
        CustomerKey,
        strftime('%Y', [Order Date]) AS Activity_Year
    FROM v_sales_financial_cleaned
)
-- BƯỚC 3: Tổng hợp bảng theo dõi Cohort Retention qua các năm 2018 - 2020
SELECT 
    c.Cohort_Year,
    COUNT(DISTINCT c.CustomerKey) AS Total_Customers_In_Cohort,
    
    -- Đếm số khách hàng active trong từng năm
    COUNT(DISTINCT CASE WHEN a.Activity_Year = '2018' THEN c.CustomerKey END) AS Active_2018,
    COUNT(DISTINCT CASE WHEN a.Activity_Year = '2019' THEN c.CustomerKey END) AS Active_2019,
    COUNT(DISTINCT CASE WHEN a.Activity_Year = '2020' THEN c.CustomerKey END) AS Active_2020,
    
    -- TÍNH TỶ LỆ GIỮ CHÂN (% RETENTION RATE) SO VỚI NĂM GỐC
    ROUND(COUNT(DISTINCT CASE WHEN a.Activity_Year = '2018' THEN c.CustomerKey END) * 100.0 / COUNT(DISTINCT c.CustomerKey), 2) AS Retention_2018_Pct,
    ROUND(COUNT(DISTINCT CASE WHEN a.Activity_Year = '2019' THEN c.CustomerKey END) * 100.0 / COUNT(DISTINCT c.CustomerKey), 2) AS Retention_2019_Pct,
    ROUND(COUNT(DISTINCT CASE WHEN a.Activity_Year = '2020' THEN c.CustomerKey END) * 100.0 / COUNT(DISTINCT c.CustomerKey), 2) AS Retention_2020_Pct

FROM customer_cohort c
LEFT JOIN customer_yearly_activity a ON c.CustomerKey = a.CustomerKey
GROUP BY c.Cohort_Year
ORDER BY c.Cohort_Year;

-- ============================================================================
-- BÀI TOÁN 3 (CẬP NHẬT): PHÂN TÍCH HIỆN TƯỢNG "ĂN THỊT" DOANH THU
-- Cập nhật: Sử dụng [Square Meters] và [Open Date] theo đúng tên cột CSV
-- ============================================================================

WITH multi_store_states AS (
    -- BƯỚC 1: Lọc ra các State/Province có từ 2 cửa hàng vật lý trở lên
    SELECT 
        State,
        Country,
        COUNT(StoreKey) AS Total_Physical_Stores
    FROM stores
    WHERE [Square Meters] IS NOT NULL AND [Square Meters] > 0
    GROUP BY State, Country
    HAVING COUNT(StoreKey) >= 2
),
store_yearly_sales AS (
    -- BƯỚC 2: Tính doanh thu triệu USD theo từng năm (2018-2020) cho từng cửa hàng
    SELECT 
        st.State,
        st.Country,
        st.StoreKey,
        st.[Open Date] AS Open_Date,
        st.[Square Meters] AS Square_Meters,
        ROUND(SUM(CASE WHEN strftime('%Y', v.[Order Date]) = '2018' THEN v.Gross_Revenue_USD ELSE 0 END) / 1000000, 2) AS Rev_2018_M,
        ROUND(SUM(CASE WHEN strftime('%Y', v.[Order Date]) = '2019' THEN v.Gross_Revenue_USD ELSE 0 END) / 1000000, 2) AS Rev_2019_M,
        ROUND(SUM(CASE WHEN strftime('%Y', v.[Order Date]) = '2020' THEN v.Gross_Revenue_USD ELSE 0 END) / 1000000, 2) AS Rev_2020_M
    FROM stores st
    INNER JOIN multi_store_states ms 
        ON st.State = ms.State AND st.Country = ms.Country
    LEFT JOIN v_sales_financial_cleaned v 
        ON st.StoreKey = v.StoreKey 
        AND v.SLA_Status = 'In-Store Purchase'
    GROUP BY st.State, st.Country, st.StoreKey, st.[Open Date], st.[Square Meters]
)
-- BƯỚC 3: Trình bày bảng so sánh hiệu suất & Kiểm chứng Cannibalization
SELECT 
    State,
    Country,
    StoreKey,
    Open_Date,
    Square_Meters,
    Rev_2018_M,
    Rev_2019_M,
    Rev_2020_M,
    -- Hiệu suất sử dụng mặt bằng năm 2020 (USD / m2)
    ROUND((Rev_2020_M * 1000000) / Square_Meters, 2) AS Revenue_Per_Sqm_2020
FROM store_yearly_sales
ORDER BY Country, State, Open_Date;