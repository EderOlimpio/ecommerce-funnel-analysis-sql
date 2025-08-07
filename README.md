# 📊 E-Commerce Funnel Analysis (SQL)

This repository contains SQL-based analysis of user behavior in an e-commerce setting, with a focus on funnel performance from product views to purchases. The project is built to explore user journeys, identify drop-off points, and generate actionable business insights.

---

## 🧠 Project Objective

To analyze user interactions across the e-commerce funnel — from **product view → add to cart → purchase** — in order to:

- Calculate funnel conversion rates
- Identify high/low-performing product categories and brands
- Detect cart abandonment behavior
- Evaluate conversion patterns by time and user type

---

## 🗂️ Dataset

- **Source**: Public dataset from [Kaggle – E-Commerce Behavior Data](https://www.kaggle.com/datasets/mkechinov/ecommerce-behavior-data-from-multi-category-store)
- **Time Period**: November 2019
- **Volume**: ~9 million rows
- **Fields**: `event_time`, `event_type`, `product_id`, `category_code`, `brand`, `price`, `user_id`, `user_session`

---

## 🛠 Tools Used

- **Database**: PostgreSQL
- **Language**: SQL
- **Environment**: Local + pgAdmin / CLI
- *(Optional: Power BI or Looker Studio for visualizations — link coming soon)*

---

## 📂 SQL Files

| File | Description |
|------|-------------|
| `funnel_overview.sql` | Overall funnel counts and conversion rates |
| `category_conversion.sql` | Conversion rates by product category |
| `time_analysis.sql` | Conversion rates by hour of day and weekday |
| `user_behavior.sql` | Funnels and segments by user (e.g. cart abandoners) |
| `cart_dropoff.sql` | Cart → purchase conversion by category and brand |

---

## 📈 Key Findings (Highlights)

- Average view → purchase conversion: **1.84%**
- Categories like `electronics.smartphone` had strong conversion; others like `apparel.shoes` showed high drop-off
- Cart abandonment rate was significant — many users added items but never completed purchase
- Purchase activity peaked during **evening hours and weekends**

---

## 📝 How to Use

1. Clone the repo  
   `git clone https://github.com/yourusername/ecommerce-funnel-analysis-sql.git`
2. Import the dataset into PostgreSQL
3. Run any of the `.sql` files in your SQL client (pgAdmin, DBeaver, TablePlus)
4. Optionally, connect to Power BI or Looker Studio to visualize metrics

---

## 📎 Related Portfolio Project

> This analysis is part of a full data project featured in my Notion portfolio.  
> [🔗 View Portfolio Project](https://www.notion.so/Eder-Olimpio-Data-Analyst-Portfolio-24536827d7838036861aeab5c6b36cde?source=copy_link)

---

## 📄 License

This project is licensed under the MIT License. You are free to use, modify, and share it for learning and non-commercial purposes.

