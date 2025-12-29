# Kimia Farma Business Performance Analysis (2020–2023)

## 📌 Project Overview
This project analyzes the business performance of Kimia Farma from 2020 to 2023 as part of the **Rakamin Big Data Analyst Project-Based Internship**.

The analysis focuses on sales performance, profitability, transaction volume, customer ratings, and geographical distribution using Google BigQuery and Google Looker Studio.

---

## 🛠 Tools & Technologies
- Google BigQuery (SQL)
- Google Looker Studio
- GitHub

---

## 📂 Dataset
The analysis uses four datasets provided by Kimia Farma:
- `kf_final_transaction`
- `kf_product`
- `kf_kantor_cabang`
- `kf_inventory`

All datasets were imported into BigQuery under:
- **Project**: `Rakamin_KF_Analytics`
- **Dataset**: `kimia_farma`

---

## 🔄 Data Processing
The main analytical table was created by:
- Joining transaction, product, and branch data
- Calculating:
  - Nett Sales
  - Nett Profit
  - Gross Profit Percentage
- Aggregating data for dashboard visualization

The SQL query can be found in:
query/analysis_kimia_farma.sql