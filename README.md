# Retail Credit Risk Analytics Platform

## Overview
Retail banks process thousands of loan applications daily. The challenge is not simply checking a credit score but understanding the deeper relationship between a customer's demographic profile, their current liquid assets, and the statistical risk of the loan they are requesting. 

This project models a robust data architecture to flag high-risk or anomalous credit applications before they are approved, using the industry-standard German Credit Risk dataset.

## Data Architecture & Engineering
Corporate data rarely exists in a single flat file. To demonstrate enterprise-level database design, the raw CSV was ingested into a PostgreSQL staging environment and normalised into a relational structure consisting of three interconnected tables:
1. `customer_profiles`: Demographic and employment categorisation.
2. `financial_assets`: Customer liquidity metrics (savings and checking account statuses).
3. `credit_origination`: Loan details including amount, duration, and stated purpose.

## Analytical Approach
With the data properly structured, advanced SQL was used to extract actionable intelligence:
* **Liquidity Profiling:** Common Table Expressions (CTEs) grouped customers by liquidity tiers, comparing cash on hand against total credit requested.
* **Anomaly Detection:** Window functions isolated loan requests that were statistically abnormal compared to historical averages for specific loan purposes.

## Data Pipeline & Visualisation
An automated data pipeline was built connecting the PostgreSQL database to R using the `DBI` package. This pipeline pulled the aggregated SQL data directly into a statistical environment, where `ggplot2` was used to map the distribution of credit amounts and visually highlight risk outliers.

## Technical Skills Highlighted
* **Database Management:** PostgreSQL, Data Normalisation, Relational Schema Design.
* **SQL Analytics:** Common Table Expressions (CTEs), Window Functions, Multi-table Joins, Aggregations.
* **Data Pipeline:** R (DBI, RPostgres), `ggplot2` for statistical anomaly visualisation.

## How to Run Locally
1. Clone this repository.
2. Execute `analysis_queries.sql` in your PostgreSQL environment to build the tables and load the data.
3. Open `credit_visualisation.R` in RStudio.
4. Update the database connection password and run the script to generate the anomaly detection plots.
