import sqlite3
import pandas as pd
import os

# 1. Kết nối vào database đã chuẩn hoá
db_path = 'retails_data.db'
conn = sqlite3.connect(db_path)

print("--- ĐANG XUẤT DỮ LIỆU SẠCH TỪ SQL VIEW RA CSV ---")

# 2. Đọc toàn bộ dữ liệu từ View v_sales_financial_cleaned
query = "SELECT * FROM v_sales_financial_cleaned;"
df_fact = pd.read_sql_query(query, conn)

# 3. Xuất ra file CSV sạch (Không chứa index)
output_file = 'Fact_Sales_Cleaned.csv'
df_fact.to_csv(output_file, index=False, encoding='utf-8')

conn.close()
print(f"-> HOÀN TẤT! Đã xuất thành công {len(df_fact):,} dòng ra file '{output_file}'.")
print("-> File này chính là BẢNG FACT CHUẨN để anh nạp vào Power BI!")