import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("postgresql://postgres:1234567@localhost:5432/Zomato_db")

folder = r"C:\Users\M.Eswar\Downloads\archive (15)"

files = {
    "orders": "orders.csv",
    "restaurant": "restaurant.csv",
    "users": "users.csv",
    "menu": "menu.csv",
    "food": "food.csv"
}

for table_name, filename in files.items():
    file_path = f"{folder}\\{filename}"
    df = pd.read_csv(file_path)
    df.to_sql(table_name, engine, if_exists="replace", index=False)
    print(f"✅ Loaded {filename} into table '{table_name}' ({df.shape[0]} rows, {df.shape[1]} columns)")

print("\n All 5 tables loaded successfully into Zomato_db!")