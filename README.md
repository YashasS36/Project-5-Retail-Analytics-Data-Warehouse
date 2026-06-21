# 🏪 Retail Analytics Data Warehouse | Data Engineering Project #5

## 📌 Project Overview

This project demonstrates the design and implementation of an End-to-End Retail Analytics Data Warehouse using Python, PostgreSQL, SQL, and Power BI.

The goal of this project is to transform raw retail sales data into a structured data warehouse that enables business reporting, performance analysis, and data-driven decision-making.

The solution includes ETL pipeline development, dimensional data modeling, SQL analytics, and interactive dashboard visualization.

## 🎯 Business Problem

Retail organizations generate large volumes of transactional data every day. Analyzing this data directly from raw files is inefficient and often leads to inconsistent reporting.

This project addresses the problem by:

* Consolidating retail sales data into a centralized warehouse
* Creating Fact and Dimension tables for efficient analytics
* Automating data transformation and loading processes
* Generating actionable business insights through dashboards

## 🛠️ Technologies Used

* Python
* Pandas
* PostgreSQL
* SQL
* Power BI
* VS Code
* Git & GitHub

## 🏗️ Project Architecture

Raw Retail Data
↓
Data Validation
↓
Data Transformation
↓
Fact & Dimension Table Creation
↓
PostgreSQL Data Warehouse
↓
SQL Analytics
↓
Power BI Dashboard
↓
Business Insights

## 📂 Project Structure

Retail_Analytics_Data_Warehouse/

├── Data/

│   └── Retail_Sales.csv

├── Output/

│   ├── Clean_Sales.csv

│   ├── Transformed_Sales.csv

│   ├── Dim_Customers.csv

│   ├── Dim_Products.csv

│   ├── Dim_Date.csv

│   └── Fact_Sales.csv

├── Scripts/

│   ├── extract.py

│   ├── validate.py

│   ├── transform.py

│   ├── fact_table.py

│   └── load.py

├── SQL/

│   ├── create_tables.sql

│   ├── load_data.sql

│   └── analytics_queries.sql

├── Dashboard/

│   └── Retail_Analytics_Dashboard.pbix

├── Architecture/

│   └── Architecture_Diagram.png

├── README.md

└── requirements.txt

## ⚙️ ETL Workflow

### 1. Extract

* Read raw retail sales data using Python and Pandas.

### 2. Validate

* Check for missing values
* Remove duplicate records
* Verify data quality

### 3. Transform

* Clean and standardize data
* Calculate business metrics
* Prepare analytical datasets

### 4. Load

* Generate dimension tables
* Generate fact tables
* Load data into PostgreSQL warehouse

## 🗄️ Data Warehouse Design

### Fact Table

Fact_Sales

Contains:

* Sales Amount
* Profit
* Quantity
* Order Information

### Dimension Tables

Dim_Customers

* Customer Details

Dim_Products

* Product Information

Dim_Date

* Calendar Attributes

This dimensional model supports efficient reporting and analytical queries.

## 📊 SQL Analytics Performed

The project includes analytical SQL queries such as:

* Total Sales Analysis
* Total Profit Analysis
* Category-wise Performance
* Product-wise Revenue
* Customer Insights
* Regional Analysis
* Top Selling Products
* Monthly Sales Trends

## 📈 Power BI Dashboard Features

The interactive dashboard provides:

✅ Total Sales KPI

✅ Total Profit KPI

✅ Total Orders KPI

✅ Average Order Value (AOV)

✅ Sales by Category

✅ Profit by Category

✅ Region-wise Sales Analysis

✅ Monthly Revenue Trends

✅ Top Performing Products

✅ Business Performance Insights
## 🔍 Key Learnings

Through this project, I gained practical experience in:

* Data Engineering Fundamentals
* ETL Pipeline Development
* Data Cleaning and Transformation
* Dimensional Data Modeling
* Data Warehousing Concepts
* PostgreSQL Database Management
* SQL Analytics
* Business Intelligence Reporting
* Power BI Dashboard Development

## 🚀 Future Enhancements

* Azure Data Factory Integration
* Azure SQL Database Deployment
* Databricks Processing Layer
* Real-Time Retail Data Pipeline
* Automated Cloud-Based Reporting

## 📸 Project Screenshots

Include screenshots of:

* Project Architecture
* Folder Structure
* Python ETL Scripts
* PostgreSQL Tables
* SQL Query Results
* Power BI Dashboard

## 👨‍💻 Author

Yashas S

Aspiring Data Engineer | Data Analyst

Skilled in Python, SQL, PostgreSQL, Power BI, Azure, Databricks, ETL Pipelines, Data Warehousing, and Analytics.

⭐ If you found this project useful, feel free to star the repository and connect with me on LinkedIn.
https://linkedin.com/in/yashas-s-73b06328b

