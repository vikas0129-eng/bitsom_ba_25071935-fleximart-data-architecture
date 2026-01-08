# FlexiMart Data Architecture Project

**Student Name:** [Vikas Pandey]  
**Student ID:** [bitsom_ba_25071935]  
**Email:** [vikas.0129@gmail.com]  
**Date:** [8 Jan 2025]

## Project Overview

This project implements a comprehensive data architecture for FlexiMart, an e-commerce platform. It includes relational database design and ETL processes, NoSQL integration for product catalog management, and a data warehouse for advanced analytics and reporting.

## Repository Structure
```
├── part1-database-etl/
│   ├── etl_pipeline.py
│   ├── schema_documentation.md
│   ├── business_queries.sql
│   └── data_quality_report.txt
├── part2-nosql/
│   ├── nosql_analysis.md
│   ├── mongodb_operations.js
│   └── products_catalog.json
├── part3-datawarehouse/
│   ├── star_schema_design.md
│   ├── warehouse_schema.sql
│   ├── warehouse_data.sql
│   └── analytics_queries.sql
└── README.md
```

## Technologies Used

- Python 3.x, pandas, mysql-connector-python
- MySQL 8.0 / PostgreSQL 14
- MongoDB 6.0

## Setup Instructions

### Database Setup

```bash
# Create databases
mysql -u root -p -e "CREATE DATABASE fleximart;"
mysql -u root -p -e "CREATE DATABASE fleximart_dw;"

# Run Part 1 - ETL Pipeline
python part1-database-etl/etl_pipeline.py

# Run Part 1 - Business Queries
mysql -u root -p fleximart < part1-database-etl/business_queries.sql

# Run Part 3 - Data Warehouse
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_schema.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql
```

### MongoDB Setup

```bash
mongosh < part2-nosql/mongodb_operations.js
```

## Key Learnings

Through this project, I learned how to design normalized relational schemas, implement ETL pipelines for data ingestion and transformation, integrate NoSQL for flexible data storage, and build a star schema for data warehousing to enable advanced analytics.

## Challenges Faced

1. Ensuring data consistency between transactional and analytical systems — solved by implementing validation queries and integrity checks.
2. Optimizing ETL performance for large datasets — addressed by using batch inserts and indexing strategies.
3. I am adding 2 ETL_pipeline.py files one with Data cleaning code and another with data cleaning and SQL connetivity (SQL connectivity may not work as I tried my best to explore and get required coding for connectivity with SQL via Python, however I am not able to successfully do the same as it was never ever covered in any of the sessions). Consider my effort.Rest other 2 parts, I have prepared well as they were covered so it is easy to work on them. This is a feedback for MASAI team.
