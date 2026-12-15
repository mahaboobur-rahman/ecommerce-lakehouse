# Olist E-Commerce Data Lakehouse

An end-to-end data engineering project built on AWS to process and transform Brazilian e-commerce data into structured datasets for analytics and reporting.

The project uses Amazon S3 for storage, Amazon Athena for SQL-based data processing, and Python with Boto3 for data ingestion. It follows a Medallion Architecture (Bronze, Silver, and Gold) to progressively transform raw data into clean, analytics-ready datasets.

The goal of this project was to build a practical cloud-based data lakehouse and understand how data moves from its original source to a structure that can be used for business reporting.

---

## Project Overview

For this project, I worked with the publicly available [Olist Brazilian E-Commerce dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), which contains information about customers, orders, products, sellers, payments, reviews, and geolocation.

I started by exploring the source CSV files to understand their structure, relationships, and data quality. Once I had a better understanding of the dataset, I used Python and Boto3 to upload the files to Amazon S3.

From there, I used Amazon Athena to create external tables and perform SQL-based transformations across the different data layers. The processed datasets are stored in Parquet format to make them more suitable for analytical queries.

The final Gold layer contains a dimensional data model with four fact tables and four dimension tables. I connected these datasets to Power BI through the Amazon Athena ODBC driver to build an analytical dashboard.

---

## Architecture

![Data Lakehouse Architecture](docs/olist_source_schema.drawio.png)

### Data Flow

The pipeline follows these steps:

1. **Data Exploration:** Explored the source CSV files using SQL Server Management Studio (SSMS) to understand the data structure, relationships, and potential data quality issues.
2. **Data Ingestion:** Used Python and Boto3 to upload the source files to Amazon S3.
3. **Bronze Layer:** Registered the raw CSV files as external tables in Amazon Athena and converted them into Parquet format.
4. **Silver Layer:** Applied SQL transformations to clean, standardize, and prepare the datasets for analytical use.
5. **Gold Layer:** Built fact and dimension tables using dimensional modelling principles.
6. **Data Consumption:** Connected Amazon Athena to Power BI through an ODBC driver and imported the Gold layer datasets to create an analytical dashboard.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud storage for raw and processed datasets |
| Amazon Athena | Serverless SQL querying and data transformations |
| AWS Boto3 | Programmatic upload of source files to S3 |
| Python | Data ingestion scripting |
| SQL | Data exploration, cleaning, transformation, and modelling |
| Apache Parquet | Columnar storage format for processed datasets |
| SQL Server Management Studio | Initial source data exploration |
| Amazon Athena ODBC Driver | Connectivity between Athena and Power BI |
| Power BI | Data visualization and analytical reporting |
| Git & GitHub | Version control and project documentation |

---

## Data Architecture

The project uses a Medallion Architecture with three main processing layers: Bronze, Silver, and Gold.

The Raw layer acts as the initial landing zone for the original source files before they enter the processing layers.

| Layer | Storage Format | Description |
|---|---|---|
| Raw | CSV | Original source files uploaded to Amazon S3 |
| Bronze | Parquet | Source data converted into a query-efficient format |
| Silver | Parquet | Cleaned and standardized datasets |
| Gold | Parquet | Business-oriented fact and dimension tables |

### Raw Layer

The Raw layer stores the original Olist dataset files in CSV format.

The source data includes information about:

- Customers
- Orders
- Order items
- Payments
- Reviews
- Products
- Sellers
- Geolocation

The original files are preserved in S3 and used as the starting point for the subsequent transformations.

### Bronze Layer

The Bronze layer contains the source data in Parquet format.

I first registered the raw CSV files as external tables in Amazon Athena. Using SQL CTAS (CREATE TABLE AS SELECT) statements, I converted the data into Parquet and stored the resulting files in Amazon S3.

This provides a more efficient storage format for subsequent processing and querying.

### Silver Layer

The Silver layer focuses on data cleaning and standardization.

I used SQL transformations in Athena to prepare the datasets for analytical modelling. This included addressing data quality issues and standardizing the data before moving it into the Gold layer.

### Gold Layer

The Gold layer contains the final analytical datasets.

I designed a dimensional model consisting of four fact tables and four dimension tables. The objective was to organize transactional information and descriptive attributes into a structure that supports analytical queries and reporting.

**Fact Tables**

| Table | Description |
|---|---|
| `fact_orders` | Order-level transactional information |
| `fact_order_items` | Individual products and items associated with orders |
| `fact_reviews` | Customer reviews and associated review information |
| `fact_payments` | Payment transactions and payment-related information |

**Dimension Tables**

| Table | Description |
|---|---|
| `dim_date` | Date attributes such as year, quarter, month, and day |
| `dim_customers` | Customer information and geographic attributes |
| `dim_sellers` | Seller information and geographic attributes |
| `dim_product` | Product information and category attributes |

### Gold Layer Star Schema

The Gold layer follows dimensional modelling principles, separating transactional data into fact tables and descriptive information into dimension tables.

This provides a structured foundation for analytical queries and makes the datasets easier to consume in reporting tools such as Power BI.

![Gold Layer Star Schema](docs/gold_layer_data_model.jpg)

---

## Power BI Dashboard

Once the Gold layer was ready, I connected Amazon Athena to Power BI Desktop using the Amazon Athena ODBC driver.

I imported the required Gold layer tables into Power BI and built a dashboard to explore the e-commerce data from different business perspectives.

The dashboard provides an overview of sales performance and other key e-commerce metrics.

![Olist Power BI Dashboard](docs/olist_sales_dashboard_png.png)

The Power BI project file is included in the repository:

[View Power BI Dashboard](docs/olist_sales_dashboard.pbix)

---

## Repository Structure

```text
ecommerce-lakehouse/
│
├── docs/
│   ├── gold_layer_data_model.jpg
│   ├── gold_layer_data_model.json
│   ├── olist_sales_dashboard.pbix
│   ├── olist_sales_dashboard_png.png
│   ├── olist_source_schema.drawio
│   └── olist_source_schema.drawio.png
│
├── ingestion/
│   └── upload_to_s3.py
│
├── notebooks/
│   └── 01_explore.ipynb
│
├── scripts/
│   └── test.py
│
├── sql/
│   ├── 01_create_databases.sql
│   ├── 02_create_raw_tables.sql
│   ├── 03_create_bronze_tables.sql
│   ├── 05_create_silver_tables.sql
│   ├── 06_create_gold_dimentions.sql
│   ├── 07_create_gold_facts.sql
│   └── 08_create_athena_views.sql
│
├── tests/
│   └── .gitkeep
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

---

## Running the Project

This project was implemented as a historical batch-processing workflow. The different stages were executed manually using Python scripts and SQL queries in Amazon Athena.

The following steps describe how to set up and execute the project.

### Prerequisites

Before getting started, you will need:

- An AWS account
- An Amazon S3 bucket
- Amazon Athena
- Python 3.x
- AWS CLI
- Boto3
- Amazon Athena ODBC driver
- Power BI Desktop

### 1. Clone the Repository

```bash
git clone https://github.com/mahaboobur-rahman/ecommerce-lakehouse.git

cd ecommerce-lakehouse
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

Activate the environment:

**Windows:**

```bash
.venv\Scripts\activate
```

**Linux / macOS:**

```bash
source .venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure AWS Credentials

Configure your AWS credentials using the AWS CLI:

```bash
aws configure
```

Provide your AWS Access Key, Secret Access Key, default region, and output format.

Make sure the configured IAM identity has the necessary permissions to access your S3 bucket and use Amazon Athena.

### 5. Download the Dataset

Download the Olist Brazilian E-Commerce dataset from Kaggle.

Extract the CSV files and place them in the local directory expected by the ingestion script.

### 6. Upload Data to Amazon S3

The ingestion script uses Python and Boto3 to upload the source files to S3.

Before running it, review the bucket name and local file paths in:

```text
ingestion/upload_to_s3.py
```

Execute the script:

```bash
python ingestion/upload_to_s3.py
```

### 7. Execute the SQL Scripts

The SQL scripts are available in the `sql/` directory.

Execute them in Amazon Athena in the appropriate order to create the databases, register the source tables, and build the processing layers.

The scripts cover:

- Database creation
- Raw external table creation
- Bronze layer transformations
- Silver layer transformations
- Gold dimension tables
- Gold fact tables
- Athena views

Review the SQL statements and update the S3 bucket names, database names, and storage locations where necessary before execution.

### 8. Connect Power BI to Amazon Athena

Install and configure the Amazon Athena ODBC driver.

Create an ODBC data source with the required AWS credentials, region, Athena workgroup, and query-results S3 location.

Open Power BI Desktop, select the ODBC connector, and connect to your Athena data source.

Import the required Gold layer tables to build your own reports and visualizations.

---

## Key Engineering Concepts

Through this project, I worked with several concepts that are commonly used in data engineering:

- Cloud-based data lake storage using Amazon S3
- Programmatic data ingestion using Python and Boto3
- Serverless SQL processing using Amazon Athena
- Medallion Architecture
- SQL-based data cleaning and transformation
- Parquet storage and columnar data formats
- Dimensional modelling
- Fact and dimension table design
- Star schema
- ODBC connectivity between Athena and Power BI
- Git-based version control

---

## Project Scope and Limitations

This project focuses on building a cloud-based batch data processing workflow.

A few things worth mentioning about the current implementation:

- The pipeline processes historical data rather than real-time streaming data.
- Pipeline stages are executed manually; automated orchestration and scheduling have not been implemented.
- Amazon Athena is used for SQL-based transformations instead of a dedicated Spark processing engine.
- Power BI is used for analytical reporting and visualization.
- The project primarily focuses on data ingestion, cloud storage, data transformation, and dimensional modelling.

These are deliberate boundaries of the current project scope, rather than features that have been implemented.

---

## Future Improvements

Some areas I would like to explore and improve in future iterations include:

- Automating pipeline execution and scheduling using AWS Step Functions or Apache Airflow.
- Implementing data quality checks and validation.
- Adding pipeline logging and error handling.
- Exploring incremental data processing instead of relying entirely on full historical loads.
- Improving pipeline monitoring and failure recovery.

---

**Author:** [Mahaboobur Rahman](https://github.com/mahaboobur-rahman)

**GitHub Repository:** [Olist E-Commerce Data Lakehouse](https://github.com/mahaboobur-rahman/ecommerce-lakehouse)
