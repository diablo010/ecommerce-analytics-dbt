
# dbt Analytics Engineering Project

An end-to-end analytics engineering project built using **dbt**, following the Medallion Architecture (Bronze, Silver, and Gold) to transform raw e-commerce data into structured, analytics-ready models.

The project demonstrates modular SQL transformations, dimensional modeling, incremental processing, data quality contracts, snapshotting, reusable macros, and business KPI generation.

## Architecture

```text
                  Source Data
                      |
                      v
               BRONZE LAYER
               (Staging Models)
                      |
                      v
                SILVER LAYER
             (Intermediate Models)
                      |
                      v
                 GOLD LAYER
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      Dimensions    Facts       KPIs
          |           |           |
          +-----------+-----------+
                      |
                      v
               Analytics & Reporting
```

## Project Structure

```text
macros/
    audit_columns.sql
    codegen_overrides.sql
    custom_model.sql
    generate_model_yaml.sql
    generate_schema_name.sql
    generate_src_yaml.sql
    rupee_to_usd.sql

models/
    bronze/
        _sources.yml
        stg_customers.sql
        stg_order_items.sql
        stg_orders.sql
        stg_payments.sql
        stg_products.sql

    silver/
        int_customer_orders.sql
        int_order_details.sql

    gold/
        _contracts/
            schema.yml

        dim/
            d_customer.sql
            d_date.sql
            d_product.sql

        fact/
            f_orders.sql
            f_sales_incremental.sql
            f_sales.sql

        kpis/
            v_customer.sql
            v_product.sql
            v_sales.sql

snapshots/
    customer_snapshot.sql

dbt_project.yml
packages.yml
README.md
```

## Data Transformation Layers

### 1. Bronze Layer – Staging

The Bronze layer contains staging models that standardize and prepare source data for downstream transformations.

| Model | Description |
|---|---|
| `stg_customers` | Customer source data |
| `stg_order_items` | Order item details |
| `stg_orders` | Order information |
| `stg_payments` | Payment information |
| `stg_products` | Product information |

### 2. Silver Layer – Intermediate

The Silver layer combines and transforms staging models to prepare business-level datasets.

| Model | Description |
|---|---|
| `int_customer_orders` | Intermediate customer and order transformations |
| `int_order_details` | Intermediate order detail transformations |

This layer separates business transformation logic from final analytical models.

### 3. Gold Layer – Analytics

The Gold layer contains dimensional models, fact models, and KPI models designed for analytical consumption.

**Dimension Models (`dim/`)**

| Model | Description |
|---|---|
| `d_customer` | Customer dimension |
| `d_date` | Date dimension |
| `d_product` | Product dimension |

**Fact Models (`fact/`)**

| Model | Description |
|---|---|
| `f_orders` | Order fact model |
| `f_sales` | Sales fact model |
| `f_sales_incremental` | Incremental sales model |

**KPI Models (`kpis/`)**

| Model | Description |
|---|---|
| `v_customer` | Customer-level KPIs |
| `v_product` | Product-level KPIs |
| `v_sales` | Sales-level KPIs |

## Snapshots

The project implements dbt snapshots to capture changes in source records over time.

- `customer_snapshot` – Tracks historical changes to customer records.

Snapshots preserve historical versions of records, enabling analysis of how source data changes over time.

## Reusable Macros

Custom macros centralize reusable transformation and automation logic.

| Macro | Purpose |
|---|---|
| `audit_columns.sql` | Reusable audit column logic |
| `codegen_overrides.sql` | Customizations to dbt-codegen behavior |
| `custom_model.sql` | Custom model generation logic |
| `generate_model_yaml.sql` | Generates model YAML definitions |
| `generate_schema_name.sql` | Custom schema naming logic |
| `generate_src_yaml.sql` | Generates source YAML definitions |
| `rupee_to_usd.sql` | Currency conversion from INR to USD |

## Data Quality and Contracts

The Gold layer includes a contracts directory containing schema definitions.

- Model and column documentation.
- Schema-level definitions.
- Data contract configuration for analytical models.

## Project Objective

The objective of this project is to build a maintainable analytics engineering workflow using dbt, moving from raw source data to analytics-ready dimensional models and business KPIs while implementing reusable macros, incremental processing, historical tracking, and data quality practices.
