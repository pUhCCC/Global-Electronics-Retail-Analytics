import sqlite3
import pandas as pd
import os

db_path = 'retails_data.db'
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

print("--- BẮT ĐẦU XÂY DỰNG & CHUẨN HOÁ DATABASE ---")

# BƯỚC 1: Đọc và chạy file SQL (01_create_schema.sql) để tạo khung bảng chuẩn
sql_file = '01_create_schema.sql'
if os.path.exists(sql_file):
    with open(sql_file, 'r', encoding='utf-8') as f:
        schema_script = f.read()
    cursor.executescript(schema_script)
    conn.commit()
    print("-> BƯỚC 1: Đã tạo khung bảng chuẩn theo file SQL (01_create_schema.sql).")
else:
    print(f"[CẢNH BÁO] Không tìm thấy file {sql_file}, kiểm tra lại!")

# BƯỚC 2: Nạp dữ liệu và CHUẨN HÓA NGÀY THÁNG chuẩn ISO YYYY-MM-DD
files_to_tables = {
    'Customers.csv': 'customers',
    'Products.csv': 'products',
    'Stores.csv': 'stores',
    'Exchange_Rates.csv': 'exchange_rates',
    'Sales.csv': 'sales'
}

print("-> BƯỚC 2: Đang nạp dữ liệu và chuẩn hoá định dạng ngày tháng...")

for csv_file, table_name in files_to_tables.items():
    if os.path.exists(csv_file):
        try:
            df = pd.read_csv(csv_file, low_memory=False, encoding='utf-8')
        except UnicodeDecodeError:
            df = pd.read_csv(csv_file, low_memory=False, encoding='latin1')
        
        # --- THỦ THUẬT ANALYST: Chuẩn hóa toàn bộ cột ngày tháng về YYYY-MM-DD ---
        date_cols = ['Order Date', 'Delivery Date', 'Date', 'Open Date', 'Birthday']
        for col in date_cols:
            if col in df.columns:
                # Ép kiểu datetime, các giá trị trống/lỗi sẽ thành NaT rồi convert sang chuỗi YYYY-MM-DD
                df[col] = pd.to_datetime(df[col], errors='coerce').dt.strftime('%Y-%m-%d')
        # --------------------------------------------------------------------------

        df.to_sql(table_name, conn, if_exists='append', index=False)
        print(f"   + Đã nạp & chuẩn hoá ngày tháng: {len(df):,} dòng vào bảng '{table_name}'.")
    else:
        print(f"   [LỖI] Không tìm thấy file {csv_file} trong folder!")

conn.close()
print("--- HOÀN TẤT! FILE 'retails_data.db' ĐÃ CHUẨN HOÁ 100% ---")