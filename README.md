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

The Gold layer follows a dimensional modeling approach, separating transactional data into fact tables and descriptive attributes into dimension tables.

The resulting star schema provides a structured foundation for analytical queries and reporting.

![Gold Layer Star Schema](docs/gold_layer_data_model.jpg)

## Power BI Dashboard

Amazon Athena is connected to Power BI Desktop through the Amazon Athena ODBC driver. The Gold layer data is imported into Power BI to create an analytical dashboard.

The dashboard provides a visual representation of the processed e-commerce data.

![Olist Power BI Dashboard](docs/olist_sales_dashboard_png.png)

The Power BI project file is available here:

[View Power BI Dashboard File](docs/olist_sales_dashboard.pbix)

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
│
├── notebooks/
│   └── 01_explore.ipynb
│
├── scripts/
│   ├── upload_to_s3.py
│   └── sql/
│       ├── 01_create_databases.sql
│       ├── 02_raw_tables.sql
│       ├── 03_bronze_ctas.sql
│       ├── 04_ctas_silver.sql
│       ├── 05_bronze_to_silver.sql
│       ├── 06_gold_dimentions.sql
│       ├── 07_gold_facts.sql
│       └── athena_views.sql
│
├── tests/
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

## Project Execution

The pipeline was implemented as a historical batch-processing workflow. The stages were executed manually using Python scripts and SQL queries in Amazon Athena.

### Prerequisites

- AWS account
- Amazon S3 bucket
- Amazon Athena
- Python 3.x
- AWS credentials configured locally
- Boto3
- Amazon Athena ODBC driver
- Power BI Desktop

### Setup

**1. Clone the repository**

```bash
git clone https://github.com/mahaboobur-rahman/ecommerce-lakehouse.git

cd ecommerce-lakehouse
```

**2. Create a virtual environment**

```bash
python -m venv .venv
```

Activate it:

Windows:

```bash
.venv\Scripts\activate
```

**3. Install dependencies**

```bash
pip install -r requirements.txt
```

**4. Configure AWS credentials**

Configure your AWS credentials locally using the AWS CLI:

```bash
aws configure
```

Ensure that the configured IAM identity has the required permissions for Amazon S3 and Athena.

**5. Prepare the dataset**

Download the Olist Brazilian E-Commerce dataset and place the source CSV files in the expected local data directory.

**6. Upload the source files**

Review the S3 bucket and local file paths in:

```text
scripts/upload_to_s3.py
```

Then execute:

```bash
python scripts/upload_to_s3.py
```

**7. Execute the SQL scripts**

Open the SQL files in `scripts/sql/` and execute the required statements in Amazon Athena.

The scripts cover:

- Database creation
- Raw external table creation
- Bronze layer transformations
- Silver layer transformations
- Gold dimension tables
- Gold fact tables
- Athena views

Update bucket names, S3 locations, and database settings where required before execution.

**8. Connect Power BI to Athena**

Install and configure the Amazon Athena ODBC driver.

Create an ODBC data source using your AWS credentials, Athena workgroup, region, and S3 query-results location.

In Power BI Desktop, use the ODBC connector to connect to Athena and import the required Gold layer tables.

## Key Engineering Concepts

This project demonstrates practical implementation of:

- AWS S3-based data lake storage
- Programmatic data ingestion using Python and Boto3
- Serverless SQL processing with Amazon Athena
- Medallion Architecture
- SQL-based data cleaning and transformation
- Parquet-based analytical storage
- Dimensional modeling
- Fact and dimension table design
- ODBC-based connectivity between Athena and Power BI
- Analytical data consumption using Power BI

## Project Scope and Limitations

- This is a historical batch-processing project, not a real-time streaming pipeline.
- Pipeline stages are executed manually; automated orchestration and scheduling are not implemented.
- Amazon Athena is used for SQL-based transformations.
- Power BI is used for analytical reporting and visualization.
- The project focuses primarily on data ingestion, storage, transformation, and dimensional modeling.

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.
