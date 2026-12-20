# Security Support Information System (SSIS)

A Business Intelligence and Decision Support System developed to demonstrate how data analytics can improve operational visibility and decision-making within the private security industry.

---

# Project Overview

Private security companies generate large amounts of operational data every day, including employee records, incident reports, attendance logs, contracts, client information, and site details. In many organizations, this information is managed across multiple spreadsheets and disconnected systems, making it difficult for managers to monitor performance and make informed decisions.

The Security Support Information System (SSIS) was developed to address this challenge by integrating operational data into a centralized Business Intelligence platform. Using Python, SQL, and Power BI, the project transforms raw datasets into interactive dashboards that provide meaningful insights into workforce management, security operations, and commercial performance.

---

# Business Problem

Managers in private security organizations need quick access to accurate operational information. However, fragmented data often makes it difficult to answer important business questions such as:

- How many employees are currently active?
- Which sites experience the highest number of incidents?
- Which clients contribute the highest contract value?
- What is the current attendance performance?
- Which contracts are active, expired, or nearing renewal?
- How are security operations performing over time?

SSIS was developed to provide a single source of truth that supports evidence-based decision-making through interactive business intelligence dashboards.

---

# Project Workflow

The project followed a complete end-to-end data analytics workflow.

### 1. Data Collection

The project began with operational datasets obtained from Kaggle. These datasets served as the foundation for the system and were cleaned and combined into the final business tables used in this project.

### 2. Data Cleaning & Transformation

Using Python and Pandas, the raw datasets were cleaned, transformed, and normalized into a relational structure.

The notebook:

[`SSIS.ipynb`](SSIS.ipynb)

was used to:

- Clean inconsistent data
- Handle missing values
- Transform data types
- Create relationships between entities
- Generate the final business tables

The processed datasets include:

- [`employee.csv`](employee.csv)
- [`incident.csv`](incident.csv)
- [`operations.csv`](operations.csv)
- [`site.csv`](site.csv)

### 3. Database Development

The processed datasets were imported into a MySQL database.

The SQL script:

[`SSIS_queries.sql`](SSIS_queries.sql)

contains the SQL queries and operations used to clean, check, and prepare the database for reporting.

### 4. Business Intelligence Development

The SQL database was connected to Power BI to create an interactive reporting solution.

The Power BI project:

[`SSIS.pbix`](SSIS.pbix)

contains the complete semantic model, DAX measures, KPIs, and dashboards used to visualize business performance.

---

# Dashboard Modules

The system consists of four interactive dashboards:

### Executive Overview

Provides executives with an overall summary of organizational performance through key business indicators.

### Workforce Analytics

Analyzes employee information, attendance, assignments, employment status, and workforce distribution.

### Operations Analytics

Monitors security incidents, response performance, incident categories, and operational trends across security sites.

### Commercial Analytics

Provides insights into contracts, clients, contract values, commercial performance, and contract status.

---

# Key Project Files

| File | Description |
|------|-------------|
| [`SSIS.pbix`](SSIS.pbix) | Interactive Power BI dashboard |
| [`SSIS.ipynb`](SSIS.ipynb) | Python notebook used for data cleaning and transformation |
| [`SSIS_queries.sql`](SSIS_queries.sql) | SQL queries used to clean and prepare the database |
| [`employee.csv`](employee.csv) | Final employee table |
| [`incident.csv`](incident.csv) | Final incident table |
| [`operations.csv`](operations.csv) | Final operations and attendance table |
| [`site.csv`](site.csv) | Final site, client, and contract table |
| [`SSIS.Overview.png`](SSIS.Overview.png) | Executive Overview dashboard preview |
| [`SSIS.Workforce.png`](SSIS.Workforce.png) | Workforce Analytics dashboard preview |
| [`SSIS.Operations.png`](SSIS.Operations.png) | Operations Analytics dashboard preview |
| [`SSIS.Commercial.png`](SSIS.Commercial.png) | Commercial Analytics dashboard preview |

---

# Technologies Used

- Python
- Pandas
- MySQL
- SQL
- Power BI
- DAX
- Power Query

---

# Skills Demonstrated

- Data Cleaning
- Data Transformation
- ETL
- Relational Database Design
- SQL Development
- Data Modeling
- Business Intelligence
- Dashboard Design
- DAX
- Data Visualization
- Business Analysis
- Decision Support Systems

---

# Dashboard Preview

The Security Support Information System includes four interactive Power BI dashboards designed to provide visibility into different areas of private security business performance.

## SSIS Dashboards

### Executive Overview Dashboard

![Executive Overview](./SSIS.Overview.png)

### Workforce Analytics Dashboard

![Workforce Analytics](./SSIS.Workforce.png)

### Operations Analytics Dashboard

![Operations Analytics](./SSIS.Operations.png)

### Commercial Analytics Dashboard

![Commercial Analytics](./SSIS.Commercial.png)

---

# Project Outcome

The Security Support Information System demonstrates how raw operational data can be transformed into a centralized Business Intelligence solution that supports strategic and operational decision-making within private security organizations.

The project showcases the complete analytics lifecycle, from raw data acquisition and transformation through database development to interactive dashboard reporting.
