# **Schema Documentation**
#Entity: customers
#Purpose: Stores core customer information.

#Attributes

#customer_id (PK): Surrogate unique identifier for each customer.

first_name: Customer’s first name.

last_name: Customer’s last name.

email: Customer’s email address (ideally unique for contact/login).

phone: Standardized contact phone number.

city: City of residence.

registration_date: Date the customer registered in the system.

#**Relationships**

One customer can place many orders (customers.customer_id 1:M orders.customer_id).

One customer can be linked to many sales records if sales.customer_id is used as a foreign key.

#**Normalization (3NF) Explanation**
This schema follows third normal form because each table represents a single, well-defined entity and all non-key attributes depend only on that entity’s key. In the customers table, attributes such as first name, last name, email, phone, city, and registration date depend solely on customer_id, which is the primary key; there are no repeating groups or multivalued attributes, satisfying first normal form.
​
Second normal form is satisfied because no table uses a composite primary key; every non-key column depends on the full key, not on part of a key. For example, in orders, order_date, total_amount, and status all depend on order_id alone.
​
Third normal form requires that there be no transitive dependencies, where a non-key attribute depends on another non-key attribute. Here, attributes like city or status are not used to determine other attributes; they just describe the row identified by the primary key. Cross-entity facts are moved to separate tables and linked via foreign keys (orders.customer_id → customers.customer_id, sales.product_id → products.product_id), so product details are not stored in orders or sales, and customer details are not duplicated in transactional tables. This eliminates update, insert, and delete anomalies such as having to change a customer’s city in multiple places or losing customer information when an order is deleted.
​

#**Functional dependencies (main ones)**

customers:

customer_id → first_name, last_name, email, phone, city, registration_date

orders:

order_id → customer_id, order_date, total_amount, status

products:

product_id → product_name, category, price, stock_quantity

sales:

transaction_id → customer_id, product_id, quantity, unit_price, transaction_date, status, total_sales_amount

These dependencies confirm that non-key attributes depend only on the primary key of their table.
​

#**Avoiding anomalies**

#**Update anomaly**: Customer contact details live only in customers, so changing an email or phone requires updating a single row, not every related order or sale.
​

#**Insert anomaly**: New products can be added to products even if they have not yet been sold, and customers can be inserted into customers before they place orders, because entity tables are independent of transaction rows.
​

#**Delete anomaly**: Deleting an orders or sales row does not erase the customer or product master data, so historical transactions can be removed without losing reference data.
​
# **Customer Table**
# customer_id, first_name, last_name, email, phone, city, registration_date
'1', 'Rahul', 'Sharma', 'rahul.sharma@gmail.com', '+919876543210', 'Bangalore', '2023-01-15'
'2', 'Priya', 'Patel', 'priya.patel@yahoo.com', '+919988776655', 'Mumbai', '2023-02-20'
'4', 'Sneha', 'Reddy', 'sneha.reddy@gmail.com', '+919123456789', 'Hyderabad', '2023-04-15'

#**Product table**
# product_id	product_name	category	price	stock_quantity	total_amount
41	Samsung Galaxy S21	Electronics	45999.00	150	6899850.00
42	Nike Running Shoes	Fashion	3499.00	80	279920.00
43	Apple MacBook Pro	Electronics	0.00	45	0.00
44	Levi's Jeans	Fashion	2999.00	120	359880.00

#**Order**
# order_id	customer_id	order_date	total_amount	status
41	1	2024-01-15	45999.00	Completed
42	2	2024-01-16	5998.00	Completed
43	3	2024-01-15	52999.00	Completed
44	5	2024-01-20	1950.00	Completed

#**Order Item**
# order_item_id	order_id	product_id	quantity	unit_price	subtotal
79	41	41	1	45999.00	45999.00
80	42	44	2	2999.00	5998.00
81	43	47	1	52999.00	52999.00
82	44	42	1	3499.00	3499.00


 