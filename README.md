# AdventWork Commercial Data Lakehouse

An end-to-end Azure Data Engineering project for building a modern, scalable, and reliable commercial's data platform.

---

## Overview

The **AdventWork Commercial Data Lakehouse** is designed to centralize, ingest, process, and transform commercial business data into structured, reliable, and analytics-ready datasets.

The platform integrates data across five core business domains:

- **Sales:** Sales transactions, revenue, and commercial performance.
- **Products:** Product information, categories, and attributes.
- **Inventory:** Stock levels, quantities, and product availability.
- **Purchases:** Procurement transactions and purchasing activities.
- **Suppliers:** Supplier information and business relationships.

Built on Microsoft Azure, the solution leverages Azure Data Factory, Azure Databricks, PySpark, Delta Lake, and dbt to implement a modern lakehouse architecture based on the **Medallion Architecture**.

The primary objective is to establish a centralized and scalable data platform that transforms operational business data into trusted, structured, and actionable insights.

---

## Architecture

The solution follows the **Medallion Architecture**, organizing data processing into three logical layers:

| Layer  | Description   | Purpose                                                        |
| :----- | :------------ | :------------------------------------------------------------- |
| Bronze | Raw Data      | Ingest and preserve source data with minimal transformation.   |
| Silver | Cleansed Data | Clean, standardize, validate, and transform raw datasets.      |
| Gold   | Curated Data  | Produce business-oriented models and analytics-ready datasets. |

### Architecture Overview

```text
                 SOURCE SYSTEM
              +------------------+
              |   Azure SQL DB   |
              +------------------+
                       |
                       v
              +------------------+
              | Azure Data       |
              | Factory (ADF)    |
              +------------------+
                       |
                       v
              +------------------+
              | Azure Databricks |
              |  External Table  |
              +------------------+
                       |
                       v
         +------------------------------+
         |      Azure Databricks        |
         |        Bronze Layer          |
         |                              |
         |  - External Tables           |
         |  - Pyspark Notebook ingest   |
         |  - Historical preservation   |
         +------------------------------+
                       |
                       v
        +-------------------------------+
        |         SILVER LAYER          |
        |      dbt Stagging Layer       |
        |                               |
        |  - Data cleansing             |
        |  - Schema standardization     |
        |  - Data validation            |
        |  - Deduplication              |
        +-------------------------------+
                       |
                       | Unit Tests and Data Validation
                       |
                       v
        +--------------------------------+
        |           GOLD LAYER           |
        |         dbt Marts layer        |
        |                                |
        |  - Curated Data models         |
        |  - Business transformations    |
        |  - Analytical datasets         |
        +--------------------------------+
                       |
                       | Testing & Docs
                       |
                       v
        +---------------------------+
        |  Pwer BI : Semantic Model |
        |           DAX             |
        |    Calculation groups     |
        |    User friendly names    |
        +---------------------------+
                       |
                       v
              Power BI : Reporting
```

### Medallion Architecture Layers

#### 1. Bronze Layer – Raw Data

The Bronze layer represents the initial landing zone for data ingested from Azure SQL Database.

Its purpose is to preserve source data while maintaining its original structure and historical information.

Key responsibilities:

- Ingest raw source data.
- Preserve original records.
- Maintain source schema information.
- Support incremental data ingestion.
- Store data using Delta Lake format.
- Provide a reliable foundation for downstream processing.

#### 2. Silver Layer – Cleansed Data

The Silver layer transforms raw data into clean, consistent, and standardized datasets.

Key responsibilities:

- Handle missing and null values.
- Remove duplicate records.
- Standardize data types and formats.
- Apply data validation rules.
- Enforce data consistency.
- Perform business-related data transformations.
- Maintain reliable and reusable datasets.

#### 3. Gold Layer – Curated Data

The Gold layer contains business-oriented datasets designed for analytical consumption.

Key responsibilities:

- Create curated business datasets.
- Implement analytical transformations.
- Generate business-level aggregations.
- Prepare datasets for reporting.
- Support commercial performance analysis.
- Deliver trusted data for business intelligence.

---

## Data Pipeline

![Azure Data Factory Pipeline](docs/images/adf_data_pipeline.png)

## Technology Stack

The project uses the following technologies:

| Category              | Technology                       |
| :-------------------- | :------------------------------- |
| Cloud Platform        | Microsoft Azure                  |
| Source Database       | Azure SQL Database               |
| Data Integration      | Azure Data Factory               |
| Data Processing       | Azure Databricks                 |
| Programming Languages | Python, PySpark, SQL             |
| Storage               | Parquet, Delta Lake              |
| Data Transformation   | dbt                              |
| Data Architecture     | Medallion Architecture           |
| Data Orchestration    | Azure Data Factory               |
| Data Quality          | dbt Tests and PySpark Validation |
| Data Modeling         | dbt                              |

### Technology Overview

- **Microsoft Azure:** Provides the cloud infrastructure for the data platform.
- **Azure SQL Database:** Acts as the primary source of commercial business data.
- **Azure Data Factory:** Manages and orchestrates data ingestion pipelines.
- **Azure Databricks:** Provides the distributed processing environment.
- **PySpark:** Implements scalable data transformations and processing logic.
- **Delta Lake:** Provides reliable storage with transactional capabilities.
- **dbt:** Supports analytical data modeling, testing, and documentation.

---

## Business Domains

The lakehouse integrates five core commercial business domains.

### 1. Sales

Focuses on commercial transactions and sales performance.

Expected data includes:

- Sales transactions.
- Sales order information.
- Revenue.
- Product sales.
- Commercial performance.

### 2. Products

Contains product-related information and attributes.

Expected data includes:

- Product details.
- Product categories.
- Product subcategories.
- Product attributes.
- Product classifications.

### 3. Inventory

Provides information about product availability and stock management.

Expected data includes:

- Inventory quantities.
- Stock levels.
- Product availability.
- Inventory movements.
- Stock monitoring.

### 4. Purchases

Focuses on procurement activities and purchasing transactions.

Expected data includes:

- Purchase transactions.
- Purchase orders.
- Procurement information.
- Purchasing quantities.
- Purchase history.

### 5. Suppliers

Contains information about suppliers and their business relationships.

Expected data includes:

- Supplier information.
- Supplier identification.
- Supplier details.
- Supplier relationships.
- Procurement-related information.

---

## Repository Structure

The repository follows a modular structure to separate orchestration, data processing, transformation, and documentation.

```text
adventwork-commercial-data-lakehouse/
│
├── adf-worklowds/
│   └── pipelines/
│       └── README.md
│
<!-- ├── databricks/
│   │
│   ├── bronze/
│   │   └── README.md
│   │
│   ├── silver/
│   │   └── README.md
│   │
│   └── gold/
│       └── README.md
│-->
├── dbt/
│   │
│   ├── models/
│   │
│   ├── tests/
│   │
│   ├── macros/
│   │
│   └── dbt_project.yml
│
├── docs/
│   ├── architecture/
│   |   └── README.md
|   └── images/
|       └──
|       └──
│
└── README.md
```

### Directory Description

| Directory            | Description                                                                        |
| :------------------- | :--------------------------------------------------------------------------------- |
| `adf/pipelines/`     | Contains Azure Data Factory pipeline definitions and orchestration configurations. |
| `databricks/bronze/` | Contains notebooks and scripts for raw data ingestion.                             |
| `databricks/silver/` | Contains notebooks and scripts for data cleansing and standardization.             |
| `databricks/gold/`   | Contains notebooks and scripts for curated business datasets.                      |
| `dbt/models/`        | Contains analytical data models.                                                   |
| `dbt/tests/`         | Contains data quality and validation tests.                                        |
| `dbt/macros/`        | Contains reusable SQL macros.                                                      |
| `docs/architecture/` | Contains architecture diagrams and technical documentation.                        |

---

## Project Objectives

The main objectives of this project are to:

1. Build a scalable and maintainable cloud-based data platform.
2. Centralize commercial business data into a unified lakehouse.
3. Establish reliable and incremental ingestion workflows.
4. Improve data quality through structured validation and transformation.
5. Organize data using a layered Medallion Architecture.
6. Implement distributed data processing using PySpark.
7. Deliver trusted datasets for reporting and business analytics.
8. Establish reusable and maintainable analytical data models.

---

### Development Roadmap

- [ ] Define the overall lakehouse architecture.
- [ ] Configure the Azure environment.
- [ ] Prepare the Azure SQL Database source.
- [ ] Implement Azure Data Factory pipelines.
- [ ] Develop Bronze layer ingestion workflows.
- [ ] Implement incremental data loading.
- [ ] Develop Silver layer transformations.
- [ ] Implement data cleansing and validation.
- [ ] Develop Gold layer curated datasets.
- [ ] Configure Delta Lake storage.
- [ ] Initialize the dbt project.
- [ ] Develop analytical dbt models.
- [ ] Implement dbt data quality tests.
- [ ] Generate dbt documentation.
- [ ] Validate end-to-end pipeline execution.
- [ ] Document the complete architecture.

---

## Project Vision

The vision of the **AdventWork Commercial Data Lakehouse** is to build a reliable commercial data foundation that transforms operational business data into structured, trusted, and actionable insights.

By combining Azure Data Factory, Azure Databricks, PySpark, Delta Lake, and dbt, the platform aims to establish a scalable data engineering solution following modern cloud data architecture principles.

The ultimate goal is to provide a **centralized** and **law-cost** lakehouse environment that supports commercial analytics, business intelligence, and data-driven decision-making.

---

## Conclusion

The AdventWork Commercial Data Lakehouse demonstrates an end-to-end approach to modern Azure Data Engineering.

Through automated ingestion, distributed processing, layered data transformation, and analytical modeling, the solution establishes a foundation for reliable and scalable commercial data management.

**From operational data to trusted business insights.**

---

_AdventWork Commercial Data Lakehouse — Modern Azure Data Engineering._
