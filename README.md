# Olist E-Commerce Data Lakehouse

An AWS-based data engineering project that transforms raw Brazilian e-commerce data into structured analytical datasets using Amazon S3, Amazon Athena, Python, and SQL.

The project implements a Medallion Architecture (Bronze, Silver, and Gold) to organize, clean, transform, and model the Olist dataset for analytical workloads.

## Project Overview

This project demonstrates the development of a cloud-based data lakehouse using AWS services and SQL-driven transformations.

The pipeline starts with the publicly available Olist Brazilian E-Commerce dataset. The source files are uploaded to Amazon S3 using Python and Boto3, where they are organized into different processing layers.

Amazon Athena is used to query and transform the data, while Parquet is used as the storage format for the processed layers to improve analytical query efficiency.

The final Gold layer contains a dimensional data model consisting of four fact tables and four dimension tables. The Gold layer is also connected to Power BI through an ODBC connection to support analytical reporting.

## Architecture

![Data Lakehouse Architecture](docs/olist_source_schema.drawio.png)

### Data Flow

1. **Data Exploration:** Examined the source CSV files using SQL Server Management Studio (SSMS) to understand the data structure, relationships, and quality before loading them into AWS.
2. **Data Ingestion:** Used Python and Boto3 to upload the source files to Amazon S3.
3. **Bronze Layer:** Created external tables in Athena to access the raw CSV files and converted the data into Parquet format.
4. **Silver Layer:** Applied SQL transformations to clean, standardize, and prepare the data for analytical modeling.
5. **Gold Layer:** Created fact and dimension tables to support analytical queries and reporting.
6. **Data Consumption:** Connected Amazon Athena to Power BI using an ODBC driver and imported the Gold layer data to build a dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud object storage and data lake |
| Amazon Athena | Serverless SQL querying and transformations |
| AWS Boto3 | Programmatic data ingestion into S3 |
| Python | Ingestion scripting |
| SQL | Data exploration, transformation, and modeling |
| Parquet | Columnar storage format |
| SQL Server Management Studio | Initial source data exploration |
| Amazon Athena ODBC Driver | Connectivity between Athena and Power BI |
| Power BI | Data visualization and analytical reporting |
| Git & GitHub | Version control and project documentation |

## Medallion Architecture

The project follows a three-layer Medallion Architecture.

| Layer | Storage Format | Description |
|---|---|---|
| Raw | CSV | Original source files uploaded to Amazon S3 |
| Bronze | Parquet | Data converted from raw CSV into a query-efficient format |
| Silver | Parquet | Cleaned and standardized datasets |
| Gold | Parquet | Business-oriented fact and dimension tables |

### Raw Layer

Stores the original Olist dataset files in CSV format.

The source data includes information about customers, orders, order items, payments, reviews, products, sellers, and geolocation.

### Bronze Layer

The raw CSV files are registered as external tables in Amazon Athena.

SQL CTAS (CREATE TABLE AS SELECT) operations are used to convert the source data into Parquet format and store the results in Amazon S3.

### Silver Layer

The Silver layer contains cleaned and standardized datasets.

SQL transformations are applied to prepare the data for downstream analytical modeling.

### Gold Layer

The Gold layer contains the final dimensional model, consisting of four fact tables and four dimension tables.

**Fact Tables**

| Table | Description |
|---|---|
| `fact_orders` | Order-level transactional data |
| `fact_order_items` | Individual items associated with orders |
| `fact_reviews` | Customer review records |
| `fact_payments` | Payment transaction records |

**Dimension Tables**

| Table | Description |
|---|---|
| `dim_date` | Date-related attributes |
| `dim_customers` | Customer attributes |
| `dim_sellers` | Seller attributes |
| `dim_product` | Product attributes |

### Gold Layer Star Schema
