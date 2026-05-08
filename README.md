# Olist E-Commerce Revenue Leakage & Customer Analytics Dashboard

> **A comprehensive Business Intelligence solution for revenue optimization, logistics efficiency, and customer satisfaction analytics**

---

## 📋 Table of Contents

- [Executive Summary](#executive-summary)
- [Business Problem](#business-problem)
- [Project Overview](#project-overview)
- [Key Business Insights](#key-business-insights)
- [Architecture & Technical Workflow](#architecture--technical-workflow)
- [Dashboard Pages & KPIs](#dashboard-pages--kpis)
- [Tech Stack](#tech-stack)
- [Installation & Setup](#installation--setup)
- [Project Structure](#project-structure)
- [Data Sources](#data-sources)
- [How to Use](#how-to-use)
- [Key Features](#key-features)
- [Project Impact](#project-impact)
- [Future Enhancements](#future-enhancements)
- [Author](#author)

---

## 📊 Executive Summary

This end-to-end Business Intelligence (BI) project transforms Brazilian e-commerce transactional data into actionable insights for stakeholders. Built on the **Olist e-commerce dataset** containing 100,000+ orders, the solution addresses critical business challenges through:

- **SQL-based relational data modeling** for enterprise-grade data architecture
- **Python ETL pipeline** for automated data ingestion and transformation
- **Interactive Power BI dashboards** with drill-down capabilities and KPI cards
- **Advanced analytics** covering revenue, logistics, and customer experience dimensions

The project demonstrates a complete BI workflow from raw data to executive dashboards, enabling data-driven decision-making across operations, sales, and customer success teams.

---

## 🎯 Business Problem

E-commerce organizations struggle to extract meaningful intelligence from massive volumes of siloed transactional and operational data. Decision-makers lack visibility into:

### Critical Business Questions Addressed

1. **Revenue Performance**: Which product categories drive revenue, and which are underperforming?
2. **Revenue Leakage**: What is the financial impact of cancellations and unavailable orders?
3. **Logistics Efficiency**: Are delivery costs scaling proportionally with revenue? What is on-time delivery performance?
4. **Geographic Insights**: Which states/regions contribute highest order volume and revenue?
5. **Operational Performance**: What are the delivery timelines and order status distributions?
6. **Customer Satisfaction**: Which categories receive the best/worst reviews? What are satisfaction trends?

### Business Impact

- **Unknown Revenue Leakage**: Inability to quantify revenue loss from operational inefficiencies
- **Poor Visibility**: No centralized view of cross-functional metrics (sales, logistics, quality)
- **Operational Blindspots**: Lack of real-time dashboards for monitoring performance
- **Missed Optimization**: No data-driven framework for category-level business decisions

---

## 🏗️ Project Overview

### What This Project Delivers

A **three-tier analytics platform** combining:

1. **Data Warehouse** — Normalized MySQL database with relational integrity
2. **ETL Pipeline** — Python-based automated data ingestion and transformation
3. **Analytics Layer** — Power BI dashboards with DAX-based KPI engineering

### Scope

- **Dataset**: 100,000+ Brazilian e-commerce orders with 8 interconnected datasets
- **Time Period**: Historical transaction data spanning multiple years
- **Geographic Coverage**: All Brazilian states
- **Metrics**: 20+ KPIs across sales, logistics, and quality dimensions

### Key Deliverables

- ✅ Normalized relational database schema
- ✅ Automated Python ETL pipeline (data_loader.py)
- ✅ 3 multi-page interactive Power BI dashboards
- ✅ Advanced DAX calculations and measures
- ✅ SQL analysis queries for ad-hoc reporting
- ✅ Complete documentation and setup guides

---

## 📈 Key Business Insights Generated

### Revenue & Leakage Analysis

| Metric | Insight |
|--------|---------|
| **Product Category Performance** | Identified top/bottom 5 categories by revenue contribution |
| **Revenue Leakage %** | Quantified financial impact of cancellations and unavailable orders |
| **Freight Cost Trends** | Analyzed freight cost growth against revenue growth trajectories |
| **Category Profitability** | Mapped categories by revenue contribution vs. order volume |

### Logistics & Operational Analytics

| Metric | Insight |
|--------|---------|
| **Geographic Distribution** | Order concentration across Brazilian states and cities |
| **On-Time Delivery Rate** | Measured delivery efficiency and SLA compliance |
| **Delivery Latency** | Analyzed actual vs. estimated delivery timelines |
| **Order Status Distribution** | Tracked orders across shipped, delivered, canceled statuses |
| **Logistics Cost Efficiency** | Correlated freight costs with delivery performance |

### Customer Quality & Experience Analytics

| Metric | Insight |
|--------|---------|
| **Customer Satisfaction Score** | Average review ratings by category and time period |
| **High-Rated Orders** | Categories with 5-star ratings and positive feedback trends |
| **Low-Rated Orders** | Categories requiring operational improvement |
| **Review Trend Analysis** | Temporal trends in customer satisfaction |
| **Review Volume Distribution** | Correlation between order volume and review completeness |

---

## 🏛️ Architecture & Technical Workflow

### Phase 1: Data Engineering

```
Raw CSV Data (8 datasets)
    ↓
[Schema Design - MySQL]
    ↓
Normalized Relational Database
(Primary/Foreign Keys, Constraints)
```

**Deliverables**:
- `01_schema_design.sql` — Complete schema with 8 interconnected tables
- Primary key constraints on customer_id, seller_id, product_id, order_id
- Foreign key relationships ensuring referential integrity

### Phase 2: Data Processing & ETL

```
Normalized Database
    ↓
[Python ETL Pipeline - data_loader.py]
    ↓
Data Validation & Transformation
    ↓
Clean, Integrated Data
```

**Process**:
1. **Connect** to MySQL using SQLAlchemy
2. **Extract** CSV files into Pandas DataFrames
3. **Transform** — Category translation, date parsing, column renaming, data cleaning
4. **Load** data into MySQL with integrity checks
5. **Validate** relationships and completeness

**Key Transformations**:
- Product category name translation (Portuguese → English)
- Timestamp parsing for temporal analysis
- Data type validation and null handling
- Duplicate detection and removal

### Phase 3: Analytics & Dashboard Development

```
Clean Data + DAX KPI Engineering
    ↓
[Power BI Data Model]
    ↓
3 Interactive Multi-Page Dashboards
(Sales, Logistics, Quality)
```

**Components**:
- DAX calculations for advanced metrics
- Interactive slicers for dimensional filtering
- Drill-down capabilities for detailed exploration
- KPI cards for executive summary
- Visuals: bar charts, line trends, maps, cards, tables

---

## 📊 Dashboard Pages & KPIs

### Dashboard 1: Sales Analytics

**Purpose**: Monitor revenue performance, identify growth opportunities, and detect leakage

**Sections**:
- Revenue trends (monthly/category)
- Freight cost analysis
- Revenue leakage detection
- Top/bottom product categories
- Category profitability matrix

**Key KPIs**:
| KPI | Definition |
|-----|-----------|
| Total Revenue | Sum of all order payments |
| Total Freight Cost | Sum of shipping costs across orders |
| Total Orders | Count of orders processed |
| Revenue Leakage % | (Canceled + Unavailable) / Total Revenue |
| Avg Order Value | Total Revenue / Total Orders |
| Revenue per Category | Category-level revenue contribution |

---

### Dashboard 2: Logistics Analytics

**Purpose**: Optimize delivery operations, monitor geographic distribution, and improve SLA compliance

**Sections**:
- Order distribution by state/city (heat map)
- On-time delivery performance
- Order status tracking
- Delivery latency analysis
- Logistics cost efficiency

**Key KPIs**:
| KPI | Definition |
|-----|-----------|
| Total Distinct Cities | Count of unique cities receiving orders |
| Total Distinct States | Count of unique states in coverage |
| On-Time Delivery % | Orders delivered by estimated date / Total orders |
| Avg Delivery Days | Average days from purchase to delivery |
| Freight Cost per Order | Total Freight / Total Orders |
| Orders by Status | Distribution across shipped/delivered/canceled |

---

### Dashboard 3: Quality Analytics

**Purpose**: Monitor customer satisfaction, identify quality issues, and track satisfaction trends

**Sections**:
- Customer review score distribution
- High-rated vs. low-rated categories
- Review trends over time
- Category quality matrix
- Review completion rate

**Key KPIs**:
| KPI | Definition |
|-----|-----------|
| Total Distinct Reviews | Count of unique customer reviews |
| Average Review Score | Mean rating (1-5 scale) |
| High-Rated Orders % | Orders with 5-star ratings / Total reviews |
| Low-Rated Orders % | Orders with ≤2 star ratings / Total reviews |
| High-Rated Categories | Categories with avg score ≥4.0 |
| Low-Rated Categories | Categories with avg score <3.0 |

---

## 🛠️ Tech Stack

| Component | Technology | Purpose |
|-----------|-----------|---------|
| **Database** | MySQL 8.0+ | Normalized relational data warehouse |
| **ETL** | Python 3.8+ | Data ingestion, transformation, loading |
| **Data Processing** | Pandas | DataFrame manipulation and cleaning |
| **Database ORM** | SQLAlchemy | Database abstraction and connection management |
| **Database Driver** | PyMySQL | MySQL connectivity |
| **Analytics** | Power BI Desktop | Interactive dashboard development |
| **DAX** | Power BI | KPI engineering and advanced calculations |
| **SQL** | MySQL | Schema design and analytical queries |
| **Version Control** | Git | Code and documentation version management |

---

## 🚀 Installation & Setup

### Prerequisites

- **Python 3.8+** installed
- **MySQL 8.0+** server running
- **Power BI Desktop** (for dashboard development)
- **Git** (optional, for version control)

### Step 1: Clone or Download Project

```bash
cd h:\E-Commerce_Revenue_Leakage
```

### Step 2: Install Python Dependencies

```bash
pip install -r requirements.txt
```

**Packages installed**:
- pandas (data manipulation)
- sqlalchemy (database ORM)
- pymysql (MySQL driver)

### Step 3: Create MySQL Database

```bash
mysql -u root -p
```

```sql
CREATE DATABASE ecom_leakage;
USE ecom_leakage;
SOURCE Sql/01_schema_design.sql;
```

### Step 4: Run ETL Pipeline

```bash
python python/data_loader.py
```

**Output**:
```
✅ Connection successful!
✅ Customers loaded
✅ Sellers loaded
✅ Products loaded
✅ Orders loaded
✅ Order Items loaded
✅ Order Payments loaded
✅ Order Reviews loaded
✅ Geolocation loaded
```

### Step 5: Validate Data in Power BI

1. Open Power BI Desktop
2. Load data from MySQL database
3. Refresh and verify data model
4. Open Dashboard files

### Step 6: Run SQL Analysis Queries

```bash
mysql -u root -p ecom_leakage < Sql/03_analysis_queries.sql
```

---

## 📁 Project Structure

```
E-Commerce_Revenue_Leakage/
│
├── README.md                              # Project documentation
├── requirements.txt                       # Python dependencies
│
├── Data/                                  # Raw CSV datasets
│   ├── olist_customers_dataset.csv        # Customer master data
│   ├── olist_sellers_dataset.csv          # Seller information
│   ├── olist_products_dataset.csv         # Product catalog
│   ├── olist_orders_dataset.csv           # Order transactions
│   ├── olist_order_items_dataset.csv      # Order line items
│   ├── olist_order_payments_dataset.csv   # Payment details
│   ├── olist_order_reviews_dataset.csv    # Customer reviews
│   ├── olist_geolocation_dataset.csv      # Geographic data
│   └── product_category_name_translation.csv # Category translation
│
├── Sql/                                   # SQL scripts
│   ├── 01_schema_design.sql               # Database schema & tables
│   └── 03_analysis_queries.sql            # Analytical SQL queries
│
├── python/                                # Python scripts & notebooks
│   ├── data_loader.py                     # ETL pipeline script
│   └── eda.ipynb                          # Exploratory Data Analysis
│
├── Dashboard/                             # Power BI dashboards
│   ├── Sales_Analytics.pbix               # Sales dashboard
│   ├── Logistics_Analytics.pbix           # Logistics dashboard
│   └── Quality_Analytics.pbix             # Quality dashboard
│
└── Images/                                # Dashboard screenshots
    ├── sales_dashboard.png
    ├── logistics_dashboard.png
    └── quality_dashboard.png
```

---

## 📊 Data Sources

### Olist Public E-Commerce Dataset

**Source**: [Kaggle - Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

**Dataset Composition**:

| File | Records | Purpose |
|------|---------|---------|
| olist_orders_dataset.csv | 99,441 | Order transactions with timestamps and status |
| olist_order_items_dataset.csv | 112,650 | Product items within orders |
| olist_customers_dataset.csv | 99,441 | Customer profiles and locations |
| olist_sellers_dataset.csv | 3,095 | Seller information and locations |
| olist_products_dataset.csv | 32,951 | Product catalog with categories |
| olist_order_payments_dataset.csv | 103,886 | Payment methods and amounts |
| olist_order_reviews_dataset.csv | 98,672 | Customer reviews and ratings |
| olist_geolocation_dataset.csv | 1,000,163 | Geographic coordinates by zip code |
| product_category_name_translation.csv | 71 | Portuguese to English category mapping |

---

## 🎮 How to Use

### Quick Start

1. **Setup** — Follow installation steps above
2. **Load Data** — Run `python/data_loader.py`
3. **Verify** — Check database: `SELECT COUNT(*) FROM orders;`
4. **Explore** — Open Jupyter notebook: `python/eda.ipynb`
5. **Visualize** — Open Power BI dashboards from `Dashboard/` folder

### Using the Dashboards

#### Sales Analytics Dashboard
1. Filter by date range using timeline slicer
2. Click category bars to drill down
3. Monitor Revenue Leakage % card for critical alerts
4. Compare top/bottom categories in profitability matrix

#### Logistics Analytics Dashboard
1. Interact with state map to filter geographically
2. Track on-time delivery % trend
3. Compare delivery performance across order statuses
4. Analyze city-level distribution

#### Quality Analytics Dashboard
1. Filter by review score range
2. Identify high/low-rated categories
3. Track satisfaction trends over time
4. Export category-level recommendations

---

## ✨ Key Features

### Data Management
- ✅ Normalized relational schema with 8 interconnected tables
- ✅ Referential integrity through primary/foreign keys
- ✅ Automated ETL pipeline for reproducible data loading
- ✅ Data validation and error handling

### Analytics Capabilities
- ✅ 20+ KPIs across revenue, logistics, and quality
- ✅ Time-series analysis for trend detection
- ✅ Geographic analytics with state/city segmentation
- ✅ Category-level performance ranking
- ✅ Revenue leakage quantification

### Dashboard Features
- ✅ Interactive slicers for multi-dimensional filtering
- ✅ Drill-down capabilities for detailed exploration
- ✅ KPI cards for executive summary
- ✅ Advanced visuals (maps, trends, comparisons)
- ✅ Mobile-responsive design
- ✅ Real-time data refresh capability

### Usability
- ✅ Clean, intuitive dashboard UI
- ✅ Clear KPI definitions and formulas
- ✅ Comprehensive documentation
- ✅ Reproducible setup process

---

## 💼 Project Impact

### Business Value

This project demonstrates:

| Impact Area | Value Delivered |
|------------|-----------------|
| **Revenue Optimization** | Identify and quantify revenue leakage; optimize category mix |
| **Operational Excellence** | Monitor delivery efficiency; improve on-time SLA |
| **Customer Experience** | Track satisfaction trends; identify quality issues |
| **Data-Driven Culture** | Enable stakeholders to make evidence-based decisions |
| **Cost Reduction** | Identify freight cost optimization opportunities |

### Stakeholder Benefits

- **Sales Team**: Category performance insights for strategic planning
- **Operations**: Real-time monitoring of delivery and logistics KPIs
- **Customer Success**: Quality trends to prioritize improvement initiatives
- **Finance**: Revenue leakage analysis for forecasting accuracy
- **Executive**: Dashboard summaries for board reporting

### Technical Demonstration

This project showcases proficiency in:

- **Business Intelligence**: End-to-end BI workflow
- **Data Engineering**: Relational schema design, ETL pipeline development
- **SQL**: Complex analytical queries, data transformation
- **Python**: Data processing, automation, ORM usage
- **Analytics**: KPI engineering, dimensional modeling
- **Dashboard Design**: Multi-page interactive reporting
- **Problem Solving**: Business question framing and solution development

---

## 🔮 Future Enhancements

### Potential Extensions

1. **Predictive Analytics**
   - Customer churn prediction models
   - Revenue forecasting using time-series analysis
   - Delivery time prediction

2. **Advanced Segmentation**
   - Customer lifetime value (CLV) analysis
   - RFM (Recency, Frequency, Monetary) segmentation
   - Geographic clustering

3. **Real-Time Monitoring**
   - Power BI automatic refresh schedules
   - Alerting system for anomalies
   - Live operational dashboards

4. **Data Pipeline Enhancements**
   - Apache Airflow for orchestration
   - Data quality framework (Great Expectations)
   - Incremental load optimization

5. **Advanced Analytics**
   - Cohort analysis for customer cohorts
   - Attribution modeling for marketing channels
   - Correlation analysis for business drivers

---

## 📞 Support & Documentation

For questions or issues:

1. Review `README.md` for setup instructions
2. Check `python/eda.ipynb` for exploratory data analysis
3. Consult `Sql/03_analysis_queries.sql` for complex queries
4. Refer to Power BI dashboard tooltips for metric definitions

---

## 👤 Author

**Prince Mudgal**

*Business Intelligence Engineer | Data Analytics Professional*

---

## 📄 License

This project uses the Olist public dataset available on Kaggle under the CC0 license.

---

**Last Updated**: May 2026

**Project Status**: ✅ Complete & Production Ready
