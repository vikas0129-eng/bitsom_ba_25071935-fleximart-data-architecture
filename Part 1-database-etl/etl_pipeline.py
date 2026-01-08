# Required libraries
import pandas as pd
import numpy as np
from dateutil import parser
import re
# 1. Read Customer CSV
file_path = "customers_raw.csv"
df = pd.read_csv(file_path)
# 2. Drop exact duplicate rows
df = df.drop_duplicates()
# 3. Replace missing emails with "Not Available"
# Handles NaN, empty strings, and whitespace-only strings
df["email"] = df["email"].replace(r"^\s*$", np.nan, regex=True)
df["email"] = df["email"].fillna("Not Available")
# 4. Standardize phone numbers to +91XXXXXXXXXX

def clean_phone(phone):
    if pd.isna(phone):
        return np.nan

    # Keep only digits
    digits = re.sub(r"\D", "", str(phone))

    # Remove leading 0 if length 11 and starts with 0
    if len(digits) == 11 and digits.startswith("0"):
        digits = digits[1:]

    # Remove leading 91 if already present and length 12
    if len(digits) == 12 and digits.startswith("91"):
        digits = digits[2:]

    # Now ensure 10-digit mobile and prepend +91
    if len(digits) == 10:
        return f"+91{digits}"

    # If it still does not match expected pattern, return original for manual review
    return phone

df["phone"] = df["phone"].apply(clean_phone)
# 5. Standardize date formats (e.g., to YYYY-MM-DD)

def parse_date_safe(x):
    if pd.isna(x) or str(x).strip() == "":
        return np.nan
    try:
        # parser.parse can handle many inconsistent formats
        return parser.parse(str(x), dayfirst=True)  # change dayfirst as per your data
    except Exception:
        return np.nan

df["registration_date"] = df["registration_date"].apply(parse_date_safe)

# Convert to standard string format if required
df["registration_date"] = df["registration_date"].dt.strftime("%Y-%m-%d")
# 6. Save cleaned data
df.to_csv("customers_cleaned.csv", index=False)


#7 # Read Product CSV
file_path = "products_raw.csv"
df = pd.read_csv(file_path)

# 8) Clean price: keep numeric where present, mark missing as "Not Available"
df["price"] = df["price"].replace(r"^\s*$", np.nan, regex=True)
df["price_num"] = pd.to_numeric(df["price"], errors="coerce")
price_missing_mask = df["price_num"].isna()
df["price"] = df["price_num"].where(~price_missing_mask, "Not Available")

# 9) Clean stock_quantity: keep numeric where present, mark missing as "Not Available"
df["stock_quantity"] = df["stock_quantity"].replace(r"^\s*$", np.nan, regex=True)
df["stock_num"] = pd.to_numeric(df["stock_quantity"], errors="coerce")
stock_missing_mask = df["stock_num"].isna()
df["stock_quantity"] = df["stock_num"].where(~stock_missing_mask, "Not Available")

# 10) Standardize category
df["category"] = df["category"].str.strip().str.lower()
category_map = {
    "electronics": "Electronics",
    "fashion": "Fashion",
    "groceries": "Groceries"
}
df["category"] = df["category"].map(category_map).fillna(df["category"])

# 11) Clean product_name spaces
df["product_name"] = (
    df["product_name"]
    .astype(str)
    .str.strip()
    .str.replace(r"\s+", " ", regex=True)
)

# 12) Compute total_amount (numeric price * numeric stock)
df["total_amount"] = df["price_num"] * df["stock_num"]

# For rows where either price or stock is missing, set "Not Available"
mask_any_missing = price_missing_mask | stock_missing_mask
df["total_amount"] = df["total_amount"].where(~mask_any_missing, "Not Available")

# 13) Drop helper numeric columns and ensure total_amount is last
df = df.drop(columns=["price_num", "stock_num"])
df = df[[*df.columns.drop("total_amount"), "total_amount"]]

df.to_csv("products_cleaned.csv", index=False)
print("Cleaned file with total_amount saved as products_cleaned.csv")


# 14) Read Sales CSV

file_path = "sales_raw.csv"
df = pd.read_csv(file_path)

# 15. Remove duplicate transactions (exact duplicate rows)
df = df.drop_duplicates()

# 16. Replace missing customer_id with "Not Available"
df["customer_id"] = df["customer_id"].replace(r"^\s*$", np.nan, regex=True)
df["customer_id"] = df["customer_id"].fillna("Not Available")

# 17. Replace missing product_id with "Not Available"
df["product_id"] = df["product_id"].replace(r"^\s*$", np.nan, regex=True)
df["product_id"] = df["product_id"].fillna("Not Available")

# 18. Standardize transaction_date to YYYY-MM-DD
def parse_date_safe(x):
    if pd.isna(x) or str(x).strip() == "":
        return np.nan
    try:
        # Automatically handle formats like 2024-01-15, 15/01/2024, 01-22-2024, etc.
        return parser.parse(str(x), dayfirst=False)
    except Exception:
        return np.nan

df["transaction_date"] = df["transaction_date"].apply(parse_date_safe)
df["transaction_date"] = df["transaction_date"].dt.strftime("%Y-%m-%d")

# 19. Compute total_sales_amount = quantity * unit_price
# Ensure numeric types
df["quantity"] = pd.to_numeric(df["quantity"], errors="coerce")
df["unit_price"] = pd.to_numeric(df["unit_price"], errors="coerce")

df["total_sales_amount"] = df["quantity"] * df["unit_price"]

# If either quantity or unit_price is missing, set total_sales_amount to "Not Available"
mask_missing = df["quantity"].isna() | df["unit_price"].isna()
df["total_sales_amount"] = df["total_sales_amount"].where(~mask_missing, "Not Available")

# 20. Save cleaned data
df.to_csv("sales_cleaned.csv", index=False)
print("Cleaned file saved as sales_cleaned.csv")


