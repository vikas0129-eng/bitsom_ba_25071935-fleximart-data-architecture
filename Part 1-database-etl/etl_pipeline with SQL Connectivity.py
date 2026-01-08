import pandas as pd
import numpy as np
import re
from pathlib import Path
from sqlalchemy import create_engine, text # type: ignore
import mysql.connector # type: ignore
from mysql.connector import Error # type: ignore

# Database configuration
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root',  # Change this
    'database': 'Fleximart'
}

def standardize_phone(phone):
    """Standardize phone to +91-XXXXXXXXXX format"""
    if pd.isna(phone):
        return None
    phone = str(phone).strip()
    # Extract digits only
    digits = re.sub(r'\D', '', phone)
    if len(digits) == 10:
        return f"+91-{digits}"
    elif len(digits) == 12 and digits.startswith('91'):
        return f"+91-{digits[2:]}"
    return phone  # Return original if can't standardize

def standardize_category(cat):
    """Standardize category names to Title Case"""
    if pd.isna(cat):
        return 'Uncategorized'
    return str(cat).strip().title()

def clean_customers(df):
    """Clean customers_raw.csv - handles missing emails, inconsistent phones, duplicates"""
    df = df.copy()
    
    print("Cleaning customers data...")
    
    
    # Handle missing emails
    df['email'] = df['email'].str.lower().str.strip()
    df['email'] = df['email'].fillna('unknown@example.com')
    
    # Standardize phone formats
    df['phone'] = df['phone'].apply(standardize_phone)
    
    # Remove duplicates (customer_id + email combination)
    initial_rows = len(df)
    df = df.drop_duplicates(subset=['customer_id', 'email'])
    print(f"Removed {initial_rows - len(df)} duplicate customers")
    
    # Standardize dates
    date_cols = df.select_dtypes(include=['object']).columns[df.columns.str.contains('date|Date', case=False)]
    for col in date_cols:
        df[col] = pd.to_datetime(df[col], errors='coerce').dt.strftime('%Y-%m-%d')
    
    # Clean numeric columns
    for col in ['age']:
        if col in df.columns:
            df[col] = pd.to_numeric(df[col], errors='coerce').fillna(0).clip(0, 120)
    
    return df

def clean_products(df):
    """Clean products_raw.csv - handles missing prices, inconsistent categories, null stock"""
    df = df.copy()
    
    print("Cleaning products data...")
    
    # Add surrogate key
    df['product_surr_key'] = range(1, len(df) + 1)
    
    # Handle missing prices (fill with median)
    if 'price' in df.columns:
        median_price = df['price'].median()
        df['price'] = pd.to_numeric(df['price'], errors='coerce').fillna(median_price).clip(0)
    
    # Standardize categories
    if 'category' in df.columns:
        df['category'] = df['category'].apply(standardize_category)
    
    # Handle null stock values
    if 'stock_quantity' in df.columns:
        df['stock_quantity'] = pd.to_numeric(df['stock_quantity'], errors='coerce').fillna(0).astype(int)
    
    # Remove duplicates by product_id
    initial_rows = len(df)
    df = df.drop_duplicates(subset=['product_id'])
    print(f"Removed {initial_rows - len(df)} duplicate products")
    
    return df

def clean_sales(df):
    """Clean sales_raw.csv - handles missing prices, inconsistent categories, null stock"""
    df = df.copy()
    
    print("Cleaning sales data...")
    
    # Add surrogate key
    df['sale_surr_key'] = range(1, len(df) + 1)
    
    # Standardize date
    if 'sale_date' in df.columns:
        df['sale_date'] = pd.to_datetime(df['sale_date'], errors='coerce').dt.strftime('%Y-%m-%d')
    
    # Clean numeric columns
    numeric_cols = ['quantity', 'unit_price', 'total_amount', 'discount']
    for col in numeric_cols:
        if col in df.columns:
            df[col] = pd.to_numeric(df[col], errors='coerce').fillna(0).clip(0)
    
    # Calculate total_amount if missing
    if 'total_amount' not in df.columns and all(col in df.columns for col in ['quantity', 'unit_price']):
        df['total_amount'] = df['quantity'] * df['unit_price']
    
    # Standardize categories if present
    if 'category' in df.columns:
        df['category'] = df['category'].apply(standardize_category)
    
    # Remove invalid sales and duplicates
    initial_rows = len(df)
    df = df.drop_duplicates()
    df = df[(df['quantity'] > 0) & (df['unit_price'] >= 0)]
    print(f"Removed {initial_rows - len(df)} invalid/duplicate sales")
    
    return df

def setup_database():
    """Create database and tables"""
    try:
        connection = mysql.connector.connect(
            host=DB_CONFIG['localhost'],
            user=DB_CONFIG['user'],
            password=DB_CONFIG['root']
        )
        cursor = connection.cursor()
        
        # Create database
        cursor.execute(f"CREATE DATABASE IF NOT EXISTS {DB_CONFIG['Fleximart']}")
        cursor.execute(f"USE {DB_CONFIG['Fleximart']}")
        
        # Create customers table
        customers_sql = """
        CREATE TABLE IF NOT EXISTS dim_customers (
            customer_id INT PRIMARY KEY AUTO_INCREMENT,
            first_name VARCHAR(50) NOT NULL,
            last_name VARCHAR(50) NOT NULL,
            email VARCHAR(100) UNIQUE NOT NULL,
            phone VARCHAR(20),
            city VARCHAR(50),
            registration_date DATE
        )
        """
        cursor.execute(customers_sql)
        
        # Create products table
        products_sql = """
        CREATE TABLE IF NOT EXISTS dim_products (
            product_id INT PRIMARY KEY AUTO_INCREMENT,
            product_name VARCHAR(100) NOT NULL,
            category VARCHAR(50) NOT NULL,
            price DECIMAL(10,2) NOT NULL,
            stock_quantity INT DEFAULT 0
        )
        """
        cursor.execute(products_sql)
        
        # Create order table
        order_sql = """
        CREATE TABLE IF NOT EXISTS dim_order(
            order_id INT PRIMARY KEY AUTO_INCREMENT,
            customer_id INT NOT NULL,
            order_date DATE NOT NULL,
            total_amount DECIMAL(10,2) NOT NULL,
            status VARCHAR(20) DEFAULT 'Pending',
            FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        )
        """
        cursor.execute(order_sql)
        
        # Create order item table
        order_item_sql = """
        CREATE TABLE IF NOT EXISTS dim_order_item(
            order_item_id INT PRIMARY KEY AUTO_INCREMENT,
            order_id INT NOT NULL,
            product_id INT NOT NULL,
            quantity INT NOT NULL,
            unit_price DECIMAL(10,2) NOT NULL,
            subtotal DECIMAL(10,2) NOT NULL,
            FOREIGN KEY (order_id) REFERENCES orders(order_id),
            FOREIGN KEY (product_id) REFERENCES products(product_id)
        )
        """
        cursor.execute(order_item_sql)
        
        
        connection.commit()
        print("Database and tables created successfully!")
        
    except Error as e:
        print(f"Database setup error: {e}")
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()

def load_and_clean_data():
    """Load and clean all CSV files"""
    files = {
        'customers': 'customers_raw.csv',
        'products': 'products_raw.csv',
        'sales': 'sales_raw.csv'
    }
    
    cleaned_data = {}
    
    for name, filename in files.items():
        try:
            print(f"\n{'='*50}")
            print(f"Processing {filename}...")
            df = pd.read_csv(filename)
            print(f"Original shape: {df.shape}")
            print(f"Columns: {list(df.columns)}")
            
            # Clean based on file type
            if name == 'customers':
                cleaned_df = clean_customers(df)
            elif name == 'products':
                cleaned_df = clean_products(df)
            elif name == 'sales':
                cleaned_df = clean_sales(df)
            
            cleaned_data[name] = cleaned_df
            print(f"Cleaned shape: {cleaned_df.shape}")
            
        except FileNotFoundError:
            print(f"❌ Error: {filename} not found!")
            continue
        except Exception as e:
            print(f"❌ Error processing {filename}: {str(e)}")
            continue
    
    return cleaned_data

def insert_to_database(cleaned_data):
    """Insert cleaned data into MySQL database"""
    try:
        engine = create_engine(f"mysql+mysqlconnector://{DB_CONFIG['user']}:{DB_CONFIG['password']}@{DB_CONFIG['host']}/{DB_CONFIG['database']}")
        
        print("\nInserting data into database...")
        
        for name, df in cleaned_data.items():
            table_name = {
                'customers': 'dim_customers',
                'products': 'dim_products', 
                'sales': 'fact_sales'
            }[name]
            
            print(f"Inserting {len(df)} rows into {table_name}...")
            df.to_sql(table_name, engine, if_exists='append', index=False, method='multi')
            print(f"✅ {table_name} loaded successfully!")
        
        print("\n🎉 All data inserted successfully!")
        
    except Exception as e:
        print(f"❌ Database insert error: {e}")

def main():
    """Main execution function"""
    print("🚀 E-Commerce Data Warehouse ETL Pipeline")
    print("=" * 60)
    
    # Step 1: Setup database
    setup_database()
    
    # Step 2: Load and clean data
    cleaned_data = load_and_clean_data()
    
    if not cleaned_data:
        print("❌ No data to process!")
        return
    
    # Step 3: Save cleaned CSVs (optional)
    output_dir = 'cleaned_data'
    Path(output_dir).mkdir(exist_ok=True)
    for name, df in cleaned_data.items():
        df.to_csv(f"{output_dir}/{name}_cleaned.csv", index=False)
    
    # Step 4: Insert to database
    insert_to_database(cleaned_data)
    
    print("\n✅ ETL Pipeline completed successfully!")
    print("📁 Cleaned files saved to 'cleaned_data/'")
    print("🗄️  Data loaded to MySQL database")

if __name__ == "__main__":
    main()
