
# Star Schema Design Documentation

## Section 1: Schema Overview

### FACT TABLE: `fact_sales`
- **Grain**: One row per product per order line item  
- **Business Process**: Sales transactions  

**Measures (Numeric Facts):**
- `quantity_sold`: Number of units sold  
- `unit_price`: Price per unit at time of sale  
- `discount_amount`: Discount applied  
- `total_amount`: Final amount (`quantity × unit_price - discount`)  

**Foreign Keys:**
- `date_key` → `dim_date`  
- `product_key` → `dim_product`  
- `customer_key` → `dim_customer`  

---

### DIMENSION TABLE: `dim_date`
- **Purpose**: Date dimension for time-based analysis  
- **Type**: Conformed dimension  

**Attributes:**
- `date_key` (PK): Surrogate key (integer, format: YYYYMMDD)  
- `full_date`: Actual date  
- `day_of_week`: Monday, Tuesday, etc.  
- `month`: 1-12  
- `month_name`: January, February, etc.  
- `quarter`: Q1, Q2, Q3, Q4  
- `year`: 2023, 2024, etc.  
- `is_weekend`: Boolean  

---

### DIMENSION TABLE: `dim_product`
- **Purpose**: Product details for sales analysis  

**Attributes:**
- `product_key` (PK): Surrogate key  
- `product_id`: Business key  
- `product_name`: Name of the product  
- `category`: Product category  
- `subcategory`: Product subcategory  
- `brand`: Brand name  
- `supplier`: Supplier name  
- `unit_cost`: Cost per unit  
- `launch_date`: Date product was introduced  

---

### DIMENSION TABLE: `dim_customer`
- **Purpose**: Customer details for segmentation and analysis  

**Attributes:**
- `customer_key` (PK): Surrogate key  
- `customer_id`: Business key  
- `customer_name`: Full name  
- `gender`: Male/Female/Other  
- `age`: Age of customer  
- `email`: Contact email  
- `phone`: Contact number  
- `city`: City of residence  
- `state`: State  
- `country`: Country  
- `loyalty_status`: e.g., Gold, Silver, Bronze  

---

## Section 2: Design Decisions (≈150 words)

We chose **transaction line-item granularity** because it provides the most detailed view of sales activity, enabling precise analysis of individual product performance within each order. This level of detail supports flexible aggregation for higher-level summaries, such as daily sales or category trends.

**Surrogate keys** were used instead of natural keys to ensure consistency, simplicity, and independence from operational systems. Natural keys (like product codes or customer IDs) can change over time or contain business logic, which may cause integrity issues. Surrogate keys are stable, numeric, and optimized for joins in a data warehouse environment.

This design supports **drill-down and roll-up operations** through hierarchical attributes in dimensions. For example, analysts can roll up from day → month → quarter → year in `dim_date` or drill down from category → subcategory → product in `dim_product`. Similarly, customer segmentation can be analyzed at country, state, or city levels.

---

## Section 3: Sample Data Flow

### Source Transaction
```
Order #101
Customer: "John Doe"
Product: "Laptop"
Quantity: 2
Price per unit: 50,000
Order Date: 2024-01-15
```

### Transformed in Data Warehouse

**fact_sales**
```json
{
  "date_key": 20240115,
  "product_key": 5,
  "customer_key": 12,
  "quantity_sold": 2,
  "unit_price": 50000,
  "discount_amount": 0,
  "total_amount": 100000
}
```

**dim_date**
```json
{
  "date_key": 20240115,
  "full_date": "2024-01-15",
  "day_of_week": "Monday",
  "month": 1,
  "month_name": "January",
  "quarter": "Q1",
  "year": 2024,
  "is_weekend": false
}
```

**dim_product**
```json
{
  "product_key": 5,
  "product_id": "P005",
  "product_name": "Laptop",
  "category": "Electronics",
  "subcategory": "Computers",
  "brand": "FlexiTech",
  "supplier": "ABC Suppliers",
  "unit_cost": 45000,
  "launch_date": "2023-06-01"
}
```

**dim_customer**
```json
{
  "customer_key": 12,
  "customer_id": "C012",
  "customer_name": "John Doe",
  "gender": "Male",
  "age": 32,
  "email": "john.doe@example.com",
  "phone": "+91-9876543210",
  "city": "Mumbai",
  "state": "Maharashtra",
  "country": "India",
  "loyalty_status": "Gold"
}
```

---
