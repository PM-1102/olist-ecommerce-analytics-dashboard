# =========================================
# DATA LOADER - ECOM LEAKAGE PROJECT
# =========================================

import pandas as pd
from sqlalchemy import create_engine, text
from getpass import getpass
from urllib.parse import quote_plus

# =========================================
# DB CONNECTION
# =========================================

username = "root"
password = quote_plus(getpass("Enter your MySQL password: "))
host = "localhost"
database = "ecom_leakage"

engine = create_engine(
    f"mysql+pymysql://{username}:{password}@{host}/{database}"
)

# Test connection
try:
    with engine.connect() as conn:
        conn.execute(text("SELECT 1"))
        print("✅ Connection successful!")
except Exception as e:
    print("❌ Connection failed:", e)
    exit()

# =========================================
# RESET ALL TABLES (SAFE RE-RUN)
# =========================================

def reset_all_tables():
    with engine.connect() as conn:
        conn.execute(text("SET FOREIGN_KEY_CHECKS = 0"))

        conn.execute(text("TRUNCATE TABLE order_reviews"))
        conn.execute(text("TRUNCATE TABLE order_payments"))
        conn.execute(text("TRUNCATE TABLE order_items"))
        conn.execute(text("TRUNCATE TABLE orders"))
        conn.execute(text("TRUNCATE TABLE customers"))
        conn.execute(text("TRUNCATE TABLE sellers"))
        conn.execute(text("TRUNCATE TABLE products"))

        conn.execute(text("SET FOREIGN_KEY_CHECKS = 1"))

        print("🧹 All tables truncated")

# Run reset
reset_all_tables()

# =========================================
# LOAD CUSTOMERS
# =========================================

df_customers = pd.read_csv("Data/olist_customers_dataset.csv")

print("Customers Rows:", df_customers.shape[0])

df_customers.to_sql(
    name="customers",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Customers loaded")

# =========================================
# LOAD SELLERS
# =========================================

df_sellers = pd.read_csv("Data/olist_sellers_dataset.csv")

print("Sellers Rows:", df_sellers.shape[0])

df_sellers.to_sql(
    name="sellers",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Sellers loaded")

# =========================================
# LOAD PRODUCTS (WITH TRANSLATION)
# =========================================

df_products = pd.read_csv("Data/olist_products_dataset.csv")
df_translation = pd.read_csv("Data/product_category_name_translation.csv")

# Merge categories
df_products = df_products.merge(
    df_translation,
    on="product_category_name",
    how="left"
)

# Replace with English category
df_products["product_category_name"] = df_products["product_category_name_english"]

# Drop extra column
df_products.drop(columns=["product_category_name_english"], inplace=True)

# 🔥 FIX COLUMN NAMES (IMPORTANT)
df_products.rename(columns={
    "product_name_lenght": "product_name_length",
    "product_description_lenght": "product_description_length"
}, inplace=True)

print("Products Rows:", df_products.shape[0])

df_products.to_sql(
    name="products",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Products loaded")

# =========================================
# LOAD ORDERS
# =========================================

df_orders = pd.read_csv("Data/olist_orders_dataset.csv")

# Convert date columns
date_cols = [
    "order_purchase_timestamp",
    "order_approved_at",
    "order_delivered_carrier_date",
    "order_delivered_customer_date",
    "order_estimated_delivery_date"
]

for col in date_cols:
    df_orders[col] = pd.to_datetime(df_orders[col], errors="coerce")

print("Orders Rows:", df_orders.shape[0])

df_orders.to_sql(
    name="orders",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Orders loaded")

# =========================================
# LOAD ORDER ITEMS
# =========================================

df_items = pd.read_csv("Data/olist_order_items_dataset.csv")

# Convert date
df_items["shipping_limit_date"] = pd.to_datetime(
    df_items["shipping_limit_date"], errors="coerce"
)

print("Order Items Rows:", df_items.shape[0])

df_items.to_sql(
    name="order_items",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Order Items loaded")

# =========================================
# LOAD PAYMENTS
# =========================================

df_payments = pd.read_csv("Data/olist_order_payments_dataset.csv")

print("Payments Rows:", df_payments.shape[0])

df_payments.to_sql(
    name="order_payments",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Payments loaded")

# =========================================
# LOAD REVIEWS
# =========================================

df_reviews = pd.read_csv("Data/olist_order_reviews_dataset.csv")

# Convert dates
df_reviews["review_creation_date"] = pd.to_datetime(
    df_reviews["review_creation_date"], errors="coerce"
)
df_reviews["review_answer_timestamp"] = pd.to_datetime(
    df_reviews["review_answer_timestamp"], errors="coerce"
)

# Select only required columns
df_reviews = df_reviews[[
    "review_id",
    "order_id",
    "review_score",
    "review_creation_date",
    "review_answer_timestamp"
]]

# 🔥 REMOVE DUPLICATES (CRITICAL FIX)
df_reviews = df_reviews.drop_duplicates(subset=["review_id"])

print("Reviews Rows (after dedup):", df_reviews.shape[0])

df_reviews.to_sql(
    name="order_reviews",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Reviews loaded")

# =========================================
# FINAL MESSAGE
# =========================================

print("\n🎉 ALL DATA LOADED SUCCESSFULLY!")