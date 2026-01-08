Use fleximart_dw;
Select * from dim_date;
Select * from dim_product;
Select * from dim_customer;
Select * from fact_sales;

INSERT INTO dim_date (date_key, full_date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend) VALUES
-- January 2024 (31 days)
(20240101, '2024-01-01', 'Monday', 1, 1, 'January', 'Q1', 2024, FALSE),
(20240102, '2024-01-02', 'Tuesday', 2, 1, 'January', 'Q1', 2024, FALSE),
(20240103, '2024-01-03', 'Wednesday', 3, 1, 'January', 'Q1', 2024, FALSE),
(20240104, '2024-01-04', 'Thursday', 4, 1, 'January', 'Q1', 2024, FALSE),
(20240105, '2024-01-05', 'Friday', 5, 1, 'January', 'Q1', 2024, FALSE),
(20240106, '2024-01-06', 'Saturday', 6, 1, 'January', 'Q1', 2024, TRUE),   
(20240107, '2024-01-07', 'Sunday', 7, 1, 'January', 'Q1', 2024, TRUE),     
(20240108, '2024-01-08', 'Monday', 8, 1, 'January', 'Q1', 2024, FALSE),
(20240114, '2024-01-14', 'Sunday', 14, 1, 'January', 'Q1', 2024, TRUE),   
(20240120, '2024-01-20', 'Saturday', 20, 1, 'January', 'Q1', 2024, TRUE), 
(20240121, '2024-01-21', 'Sunday', 21, 1, 'January', 'Q1', 2024, TRUE),   
(20240127, '2024-01-27', 'Saturday', 27, 1, 'January', 'Q1', 2024, TRUE), 
(20240128, '2024-01-28', 'Sunday', 28, 1, 'January', 'Q1', 2024, TRUE),   
(20240110, '2024-01-10', 'Wednesday', 10, 1, 'January', 'Q1', 2024, TRUE),    
(20240111, '2024-01-11', 'Thursday', 11, 1, 'January', 'Q1', 2024, TRUE),   
(20240112, '2024-01-12', 'Friday', 12, 1, 'January', 'Q1', 2024, TRUE), 
(20240113, '2024-01-13', 'Saturday', 13, 1, 'January', 'Q1', 2024, TRUE),  
-- February 2024 (29 days - leap year)
(20240201, '2024-02-01', 'Thursday', 1, 2, 'February', 'Q1', 2024, FALSE),
(20240202, '2024-02-02', 'Friday', 2, 2, 'February', 'Q1', 2024, FALSE),
(20240203, '2024-02-03', 'Saturday', 3, 2, 'February', 'Q1', 2024, TRUE),  
(20240204, '2024-02-04', 'Sunday', 4, 2, 'February', 'Q1', 2024, TRUE),    
(20240205, '2024-02-05', 'Monday', 5, 2, 'February', 'Q1', 2024, FALSE),
(20240206, '2024-02-06', 'Tuesday', 6, 2, 'February', 'Q1', 2024, FALSE),
(20240207, '2024-02-07', 'Wednesday', 7, 2, 'February', 'Q1', 2024, FALSE),
(20240208, '2024-02-08', 'Thursday', 8, 2, 'February', 'Q1', 2024, FALSE),
(20240210, '2024-02-10', 'Saturday', 10, 2, 'February', 'Q1', 2024, TRUE), 
(20240211, '2024-02-11', 'Sunday', 11, 2, 'February', 'Q1', 2024, TRUE),  
(20240217, '2024-02-17', 'Saturday', 17, 2, 'February', 'Q1', 2024, TRUE), 
(20240218, '2024-02-18', 'Sunday', 18, 2, 'February', 'Q1', 2024, TRUE),   
(20240224, '2024-02-24', 'Saturday', 24, 2, 'February', 'Q1', 2024, TRUE), 
(20240225, '2024-02-25', 'Sunday', 25, 2, 'February', 'Q1', 2024, TRUE);   

select * from dim_date;

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
-- Electronics (10 products)
('ELEC001', 'iPhone 15 Pro Max', 'Electronics', 'Smartphones', 109999.00),
('ELEC002', 'Samsung Galaxy S24 Ultra', 'Electronics', 'Smartphones', 124999.00),
('ELEC003', 'MacBook Pro 16 M3', 'Electronics', 'Laptops', 249999.00),
('ELEC004', 'Sony WH-1000XM5', 'Electronics', 'Headphones', 29999.00),
('ELEC005', 'Samsung 55" QLED 4K', 'Electronics', 'Televisions', 89999.00),
('ELEC006', 'Logitech MX Master 3S', 'Electronics', 'Peripherals', 12499.00),
('ELEC007', 'Apple Watch Ultra 2', 'Electronics', 'Smartwatches', 79999.00),
('ELEC008', 'Dell UltraSharp 27" 4K', 'Electronics', 'Monitors', 45999.00),
('ELEC009', 'AirPods Pro 2nd Gen', 'Electronics', 'Earphones', 24999.00),
('ELEC010', 'Kindle Paperwhite', 'Electronics', 'E-Readers', 15999.00),

-- Fashion (8 products)
('FASH001', 'Gucci Leather Handbag', 'Fashion', 'Handbags', 125000.00),
('FASH002', 'Levi\'s 511 Slim Fit Jeans', 'Fashion', 'Men Apparel', 4999.00),
('FASH003', 'Nike Air Jordan 1 High', 'Fashion', 'Footwear', 15999.00),
('FASH004', 'Zara Wool Blazer', 'Fashion', 'Men Apparel', 12999.00),
('FASH005', 'Ray-Ban Wayfarer Sunglasses', 'Fashion', 'Accessories', 12499.00),
('FASH006', 'Adidas Ultraboost 23', 'Fashion', 'Footwear', 17999.00),
('FASH007', 'H&M Floral Maxi Dress', 'Fashion', 'Women Apparel', 3499.00),
('FASH008', 'Rolex Submariner', 'Fashion', 'Watches', 850000.00),

-- Grocery (7 products)
('GROC001', 'Amul Pure Ghee 1L', 'Grocery', 'Dairy', 799.00),
('GROC002', 'Patanjali Atta 5kg', 'Grocery', 'Staples', 349.00),
('GROC003', 'Lipton Green Tea 100g', 'Grocery', 'Beverages', 299.00),
('GROC004', 'Dabur Honey 500g', 'Grocery', 'Sweeteners', 399.00),
('GROC005', 'Fortune Sunflower Oil 5L', 'Grocery', 'Cooking Oil', 899.00),
('GROC006', 'Maggi 2 Min Noodles 12pk', 'Grocery', 'Instant Food', 199.00),
('GROC017', 'Britannia Good Day 400g', 'Grocery', 'Biscuits', 149.00);

select * from dim_product;

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
-- Delhi customers (4)
('CUST001', 'Rahul Sharma', 'Delhi', 'Delhi', 'Premium'),
('CUST002', 'Priya Gupta', 'Delhi', 'Delhi', 'Regular'),
('CUST003', 'Amit Singh', 'Delhi', 'Delhi', 'VIP'),
('CUST004', 'Neha Kapoor', 'Delhi', 'Delhi', 'Regular'),

-- Mumbai customers (4)
('CUST005', 'Rohit Patel', 'Mumbai', 'Maharashtra', 'Premium'),
('CUST006', 'Sneha Desai', 'Mumbai', 'Maharashtra', 'Regular'),
('CUST007', 'Vikram Joshi', 'Mumbai', 'Maharashtra', 'VIP'),
('CUST008', 'Anita More', 'Mumbai', 'Maharashtra', 'Economy'),

-- Bangalore customers (4)
('CUST009', 'Arjun Reddy', 'Bangalore', 'Karnataka', 'Premium'),
('CUST010', 'Divya Nair', 'Bangalore', 'Karnataka', 'Regular'),
('CUST011', 'Kiran Kumar', 'Bangalore', 'Karnataka', 'VIP'),
('CUST012', 'Pooja Hegde', 'Bangalore', 'Karnataka', 'Regular'),

-- Chennai customers (3)
('CUST013', 'Ramesh Iyer', 'Chennai', 'Tamil Nadu', 'Premium'),
('CUST014', 'Lakshmi R', 'Chennai', 'Tamil Nadu', 'Economy'),
('CUST015', 'Suresh Babu', 'Chennai', 'Tamil Nadu', 'Regular');


INSERT INTO fact_sales (
    date_key,
    product_key,
    customer_key,
    quantity_sold,
    unit_price,
    discount_amount,
    total_amount
) VALUES
(20240101, 1, 1, 1, 109999.00, 0.00, 1 * 109999.00), 
(20240102, 2, 2, 1, 124999.00, 0.00, 1 * 124999.00),   
(20240103, 3, 3, 1, 249999.00, 5000.00, (1 * 249999.00) - 5000.00), 
(20240104, 4, 4, 2, 29999.00, 0.00, 2 * 29999.00),    
(20240105, 5, 5, 1, 89999.00, 2000.00, (1 * 89999.00) - 2000.00), 
(20240106, 6, 6, 4, 12499.00, 0.00, 4 * 12499.00),   
(20240107, 7, 7, 5, 79999.00, 5000.00, (5 * 79999.00) - 5000.00), 
(20240108, 8, 8, 2, 45999.00, 0.00, 2 * 45999.00), 
(20240110, 9, 9, 1, 24999.00, 0.00, 1 * 24999.00),  
(20240111,10,10,2, 15999.00, 1000.00, (2 * 15999.00) - 1000.00), 
(20240112,11,11,1,125000.00,10000.00,(1 * 125000.00) - 10000.00), 
(20240113,12,12,4,  4999.00, 0.00, 4 *  4999.00),  
(20240114,13,13,5, 15999.00,2000.00,(5 * 15999.00) - 2000.00),  
(20240120,14,14,3, 12999.00,1000.00,(3 * 12999.00) - 1000.00),    
(20240121,15,15,4, 12499.00, 0.00, 4 * 12499.00),     
(20240127,16,11,5, 17999.00,1500.00,(5 * 17999.00) - 1500.00),   
(20240128,17,12,6,  3499.00, 0.00, 6 *  3499.00),      
(20240201,18, 1,1,850000.00,25000.00,(1 * 850000.00) - 25000.00), 
(20240202,19, 2,2,   799.00,   0.00, 2 *   799.00), 
(20240205,22, 5,1,   399.00,   0.00, 1 *   399.00), 
(20240206,23, 6,1,   349.00,   0.00, 1 *   349.00),  
(20240207,24, 7,2,   199.00,   0.00, 2 *   199.00), 
(20240208,25, 8,3,   149.00,   0.00, 3 *   149.00), 
(20240203,20, 3,4,   349.00,   0.00, 4 *   349.00),
(20240204,21, 4,5,   299.00,  50.00,(5 *   299.00) - 50.00),
(20240102,11, 9,1,125000.00,15000.00,(1 * 125000.00) - 15000.00),
(20240103,12,10,2,  4999.00,   0.00, 2 *  4999.00),
(20240104,13,11,1, 15999.00,   0.00, 1 * 15999.00),
(20240105,14,12,1, 12999.00, 1000.00,(1 * 12999.00) - 1000.00),
(20240106, 1,13,3,109999.00,10000.00,(3 * 109999.00) - 10000.00),
(20240106, 9,14,4, 24999.00, 2000.00,(4 * 24999.00) - 2000.00),
(20240107,10,15,3, 15999.00,   0.00, 3 * 15999.00),
(20240107,15, 1,5, 12499.00,   0.00, 5 * 12499.00),
(20240110, 5, 2,1, 89999.00, 5000.00,(1 * 89999.00) - 5000.00),
(20240111, 6, 3,2, 12499.00,   0.00, 2 * 12499.00),
(20240112, 7, 4,1, 79999.00, 3000.00,(1 * 79999.00) - 3000.00),
(20240112, 8, 5,1, 45999.00,   0.00, 1 * 45999.00),
(20240113, 2, 6,4,124999.00,10000.00,(4 * 124999.00) - 10000.00),
(20240113,19, 7,6,   799.00,   0.00, 6 *   799.00),
(20240114,20, 8,5,   349.00,   0.00, 5 *   349.00),
(20240114,21, 9,4,   299.00,  40.00,(4 *   299.00) - 40.00),
(20240210,19,10,4,   799.00,   0.00, 4 *   799.00), 
(20240211,20,11,5,   349.00,   0.00, 5 *   349.00), 
(20240217,21,12,6,   299.00,  60.00,(6 *   299.00) - 60.00),     
(20240218,22,13,5,   399.00,   0.00, 5 *   399.00), 
(20240224,23,14,4,   349.00,   0.00, 4 *   349.00), 
(20240225,24,15,6,   199.00,   0.00, 6 *   199.00); 
