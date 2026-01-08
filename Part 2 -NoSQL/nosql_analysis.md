# **NoSQL Analysis Report**

---

## **Section A: Limitations of RDBMS**
Relational databases use a fixed schema, which makes them rigid when handling diverse product attributes.  
- **Different attributes per product type**: Laptops require fields like RAM and processor, while shoes need size and color. In RDBMS, this means adding many nullable columns or creating multiple tables, leading to complexity.  
- **Frequent schema changes**: Adding new product types requires altering table structures, which is costly and disruptive.  
- **Nested data storage**: Customer reviews with multiple attributes (rating, comment, timestamp) need separate tables and joins, increasing query complexity and reducing performance.  

Overall, relational models struggle with flexibility and scalability for highly variable and hierarchical data.

---

## **Section B: NoSQL Benefits**
MongoDB, a document-oriented NoSQL database, solves these issues through:  
- **Flexible schema**: Each product can have its own attributes without predefined columns.  
- **Embedded documents**: Reviews can be stored inside the product document, eliminating complex joins and improving query performance.  
- **Horizontal scalability**: MongoDB supports sharding, making it easier to handle large volumes of diverse data across multiple servers.  

This flexibility and scalability make MongoDB ideal for dynamic catalogs where product attributes and structures frequently change.

---

## **Section C: Trade-offs**
Two disadvantages of using MongoDB instead of MySQL:  
- **Weaker ACID guarantees**: MongoDB does not provide strong transactional consistency across multiple documents, which can be critical for financial operations.  
- **Limited complex query support**: SQL is more mature for complex joins and aggregations, making certain analytical queries harder in MongoDB.  

Additionally, MongoDB may require more storage space due to document duplication.
