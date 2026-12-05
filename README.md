# Banking Data Warehouse using Snowflake

## Project Overview

This is a hands-on banking data warehouse project built to practise data
engineering concepts using Snowflake SQL.

The project uses a Medallion Architecture with three layers:

-   **Bronze:** Stores raw banking data.
-   **Silver:** Stores transformed and structured data.
-   **Gold:** Contains business-focused analytical models.

The project covers data loading, data transformation, historical
tracking, orchestration and business analytics.

## Technology Stack

-   Snowflake
-   SQL
-   Snowflake Streams
-   Snowflake Stored Procedures
-   Snowflake Tasks
-   Snowflake Dynamic Tables
-   Medallion Architecture
-   SCD Type 2

## Data Model

The project uses four main banking entities:

  Entity             Description
  ------------------ -------------------------------
  Customer           Customer details
  Account            Bank account details
  Branch             Bank branch information
  Bank Transaction   Customer banking transactions

## Bronze Layer

The Bronze layer stores raw banking records in the following tables:

-   `BRZ_CUSTOMER`
-   `BRZ_ACCOUNT`
-   `BRZ_BRANCH`
-   `BRZ_BANK_TRANSACTION`

Snowflake append-only Streams are used to track newly inserted records
for downstream processing.

## Silver Layer

The Silver layer contains staging tables and transformed dimensional
data.

### Staging tables

-   `STG_CUSTOMER`
-   `STG_ACCOUNT`
-   `STG_BRANCH`
-   `STG_BANK_TRANSACTION`

### Dimension and fact tables

-   `DIM_CUSTOMER`
-   `DIM_ACCOUNT`
-   `DIM_BRANCH`
-   `FACT_BANK_TRANSACTION`

### Implementation

-   Used Stored Procedures to move data from Streams into staging
    tables.
-   Implemented SCD Type 2 for Customer, Account and Branch dimensions
    to maintain historical records.
-   Implemented transaction fact loading with duplicate protection.
-   Used Snowflake Tasks to orchestrate staging and Silver-layer
    processing.

## Gold Layer

The Gold layer contains business-oriented analytical models created
using Snowflake Dynamic Tables.

Current analytical models include:

  -----------------------------------------------------------------------
  Dynamic Table                       Purpose
  ----------------------------------- -----------------------------------
  `GOLD_DAILY_TRANSACTION_SUMMARY`    Summarises transaction amounts by
                                      day, branch, transaction type and
                                      channel.

  `GOLD_DAILY_TRANSACTION_COUNT`      Calculates daily transaction counts
                                      and status-wise counts.

  `GOLD_CUSTOMER_LOYALTY`             Segments customers based on
                                      successful transaction activity.

  `GOLD_OLD_CUSTOMER_ANALYTICS`       Analyses customer tenure using the
                                      earliest account opening date.
  -----------------------------------------------------------------------

The customer loyalty categories and tenure bands use illustrative
business rules for learning purposes.

## Key Concepts Practised

-   Medallion Architecture
-   Snowflake database and schema design
-   Streams and change processing
-   Stored Procedures
-   Task orchestration
-   SCD Type 2
-   Dimension and fact modelling
-   SQL aggregations and analytical queries
-   Dynamic Tables

## Project Scope

This is a learning and portfolio project intended to demonstrate
practical data engineering concepts. It is not a production banking
platform.

The Gold-layer business rules are examples and should be adjusted to
match real business requirements. The transaction fact loading logic is
insert-oriented; handling transaction corrections and other production
scenarios would require additional implementation.

## Future Enhancements

-   Complete and document the data ingestion workflow.
-   Add further Gold-layer business analytics.
-   Connect Gold models to Power BI.
-   Add data quality checks and reconciliation.
-   Explore dbt for transformation management.

## Author

**Banking Data Warehouse --- Snowflake SQL Project**

A hands-on project focused on building a structured banking data
warehouse and transforming raw records into business-oriented analytical
datasets.
