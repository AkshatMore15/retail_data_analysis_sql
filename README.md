# Retail Data Analysis Project

## Overview
This project is focused on retail data analysis using SQL and CSV data files. It provides a set of SQL queries to analyze customer, transaction, and product category data for a retail business. The analysis covers sales, returns, customer demographics, product categories, and store performance.

## Project Structure
- `Customer.csv`: Contains customer demographic information (ID, DOB, Gender, City Code).
- `prod_cat_info.csv`: Contains product category and subcategory mapping.
- `Transactions.csv`: Contains transaction records, including sales and returns, product and store details.
- `RETAIL_ANALYSIS.sql.sql`: SQL script with queries for data analysis and insights.

## Data Files
### Customer.csv
- `customer_Id`: Unique customer identifier
- `DOB`: Date of birth
- `Gender`: Gender of the customer
- `city_code`: Code representing the city

### prod_cat_info.csv
- `prod_cat_code`: Product category code
- `prod_cat`: Product category name
- `prod_sub_cat_code`: Product subcategory code
- `prod_subcat`: Product subcategory name

### Transactions.csv
- `transaction_id`: Unique transaction identifier
- `cust_id`: Customer ID (foreign key)
- `tran_date`: Transaction date
- `prod_subcat_code`: Product subcategory code
- `prod_cat_code`: Product category code
- `Qty`: Quantity (negative for returns)
- `Rate`: Rate per item
- `Tax`: Tax amount
- `total_amt`: Total transaction amount
- `Store_type`: Type of store (e.g., e-Shop, TeleShop, Flagship store, MBR)

## SQL Analysis (`RETAIL_ANALYSIS.sql.sql`)
The SQL script performs the following analyses:
- Database and table creation
- Data exploration (viewing tables)
- Record counts and grand totals
- Return transaction analysis
- Date formatting and range analysis
- Product and store performance (top categories, revenue, sales, returns)
- Customer demographics (age, gender, city)
- Channel analysis (store types)
- Subcategory and category breakdowns
- Advanced aggregations (average sales, top products, etc.)

## How to Use
1. Load the CSV files into your SQL database as tables (`Customer`, `prod_cat_info`, `Transactions`).
2. Run the queries in `RETAIL_ANALYSIS.sql.sql` to generate insights and reports.
3. Modify or extend the queries as needed for deeper analysis.

## Requirements
- SQL database (MySQL or compatible)
- Ability to import CSV files as tables

## Example Insights
- Total number of customers, products, and transactions
- Most popular product categories and subcategories
- Sales and returns by channel and category
- Customer demographics and purchasing behavior

## License
This project is for educational and analytical purposes.
