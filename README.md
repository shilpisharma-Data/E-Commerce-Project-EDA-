# 🛒 E-commerce SQL EDA Project

## 📌Project Overview

This project performs **Exploratory Data Analysis (EDA)** on an e-commerce dataset using **SQL**.

The goal is to understand customer behavior, sales trends, and product performance by analyzing raw transactional data. Insights from this analysis can guide business decisions, optimize revenue, and improve inventory management.

## 📁  Dataset Overview
The dataset used is `ecommerce_data.csv` containing transactional e-commerce records.  
Key columns include:
- `InvoiceNo` – Invoice number
- `StockCode` – Product code
- `Description` – Product description
- `Quantity` – Number of items per transaction
- `InvoiceDate` – Date and time of the transaction
- `UnitPrice` – Price per item
- `CustomerID` – Unique customer identifier
- `Country` – Customer's country

## 🔧Project Workflow
Here’s a step-by-step breakdown of what we do in this project:

##  Database and Table Creation

To set up the project database and table, follow these steps:

 Create a new SQL database:
  ``` sql
   CREATE DATABASE ecommerce_project;
   USE ecommerce_project;

   CREATE TABLE ecommerce_data (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate VARCHAR(30),
    UnitPrice DECIMAL(10,2),
    CustomerID INT
);
```

###  Data Import
Import CSV into the ECommerce_data table using SQL Client, such as MySQL Workbench from Kaggle datasets. Due to large file size, the dataset is not included in this repository.

Download here: https://www.kaggle.com/datasets/carrie1/ecommerce-data

### 🔍 Data Exploration
After importing the data into the SQL table, we performed exploratory data analysis (EDA) to understand the structure and quality of the dataset. The main steps included:

1.  Checking the dataset structure

- Examined the columns, data types, and total number of rows.

- Verified the presence of key fields such as InvoiceNo, CustomerID, Quantity, UnitPrice, Description, and InvoiceDate.

 2. Handling missing or invalid data

- Identified rows with missing CustomerID and removed them.

- Checked for null or empty values in Description and other important columns.

- Removed rows with zero or negative UnitPrice where appropriate.

3. Standardizing date formats

- Converted InvoiceDate from string to proper datetime format for easier monthly and yearly analysis.

 4. Analyzing key metrics

- Total revenue by calculating Quantity × UnitPrice.

- Total number of orders and unique customers.

- Monthly sales trends to identify peak sales periods.

5. Product-level analysis

- Identified top-selling products.

- Calculated products with the highest returns and revenue lost.

- Categorized product descriptions for clarity in analysis.

6. Customer-level analysis

- Identified high-value customers based on total spending.

- Examined purchasing patterns, frequency, and trends over time.

The data exploration helped clean the dataset, detect anomalies, and generate insights that guided further analysis and reporting.

## 📊 Business Insights

After performing exploratory data analysis on the e-commerce dataset, several important business insights were identified:

1. Revenue Concentration
A small group of customers contributes a significant portion of total revenue. Identifying and retaining these high-value customers can improve long-term profitability.

2. Monthly Sales Trends
Sales vary across months, showing clear peak periods where revenue and order volumes increase. Businesses can use this information to plan promotions, manage inventory, and prepare for high-demand seasons.

3. Product Performance
Some products generate significantly higher sales than others. These top-performing products can be prioritized for marketing, inventory restocking, and product bundling strategies.

4. Product Returns Impact
Certain products have a high number of returns, which leads to revenue loss. Monitoring these items can help identify issues related to product quality, packaging, or customer expectations.

5. Customer Purchasing Behavior
Customers tend to purchase certain products repeatedly, indicating strong product demand. Understanding these patterns can help businesses design loyalty programs and personalized recommendations.

6. Data Quality Importance
The analysis revealed issues such as missing customer IDs, incorrect stock entries, and unsellable products. Cleaning and maintaining high-quality data is essential for accurate reporting and decision-making.

Overall, the analysis helps businesses better understand customer behavior, product performance, and sales patterns, enabling data-driven strategies to improve revenue and operational efficiency.
