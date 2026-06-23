# Netflix Analytics Pipeline

A production-ready data transformation and analytics pipeline built with **dbt** and **Snowflake** to analyze Netflix content data.

## Overview

This project demonstrates an end-to-end analytics workflow: ingesting raw data → transforming it into clean, tested tables → generating analytical insights.

**Key Stats:**
- 5,000+ Netflix titles analyzed
- 5 data models (1 staging, 4 analytical)
- 4 automated data quality tests
- Auto-generated documentation with lineage

## Architecture

### Data Layers

**Raw Data (Seeds)**
- `netflix_titles.csv` → Loaded into Snowflake as `PUBLIC_RAW.netflix_titles`

**Staging Layer (Views - Data Cleaning)**
- `stg_netflix_titles` → Cleans raw data, standardizes ratings, handles nulls

**Analytics Layer (Tables - Optimized for Analysis)**
- `netflix_by_type` → Content distribution (Movies vs TV Shows)
- `netflix_by_rating` → Content breakdown by age rating and type
- `netflix_release_trends` → Yearly content trends and growth analysis
- `netflix_content_summary` → High-level metrics and KPIs

## Key Features

✅ **Modular Architecture** - Separation of concerns (raw → staging → analytics)
✅ **Data Quality Testing** - 4 automated tests validating accuracy
✅ **Auto-Generated Docs** - Complete lineage and metadata via dbt docs
✅ **Version Control** - All SQL in Git with proper workflow
✅ **Cloud Data Warehouse** - Snowflake for scalable analytics
✅ **Production-Ready** - Proper materialization strategy (views vs tables)

## Running the Project

### Prerequisites
- dbt installed (`pip install dbt-snowflake`)
- Snowflake account with access credentials
- `profiles.yml` configured with Snowflake connection

### Commands

```bash
# Load raw data from CSV into Snowflake
dbt seed

# Build all models (staging → analytics)
dbt run

# Run data quality tests
dbt test

# Generate and serve documentation locally
dbt compile --write-index
dbt docs serve
```

Then open `http://127.0.0.1:8580` to explore the interactive documentation.

## Project Structure
