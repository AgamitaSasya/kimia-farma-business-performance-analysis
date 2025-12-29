-- =====================================================
-- Kimia Farma Business Performance Analysis
-- Period: 2020 - 2023
-- Tool   : Google BigQuery
-- =====================================================

CREATE OR REPLACE TABLE
  `Rakamin_KF_Analytics.kimia_farma.analysis_kimia_farma` AS

SELECT
  ft.transaction_id,
  ft.date,
  ft.branch_id,
  kc.branch_name,
  kc.kota,
  kc.provinsi,
  kc.rating AS rating_cabang,
  ft.customer_name,
  ft.product_id,
  p.product_name,
  ft.price AS actual_price,
  ft.discount_percentage,

  -- Gross Profit Percentage
  CASE
    WHEN ft.price <= 50000 THEN 0.10
    WHEN ft.price > 50000 AND ft.price <= 100000 THEN 0.15
    WHEN ft.price > 100000 AND ft.price <= 300000 THEN 0.20
    WHEN ft.price > 300000 AND ft.price <= 500000 THEN 0.25
    ELSE 0.30
  END AS gross_profit_percentage,

  -- Nett Sales
  ft.price * (1 - ft.discount_percentage) AS nett_sales,

  -- Nett Profit
  (ft.price * (1 - ft.discount_percentage)) *
  CASE
    WHEN ft.price <= 50000 THEN 0.10
    WHEN ft.price > 50000 AND ft.price <= 100000 THEN 0.15
    WHEN ft.price > 100000 AND ft.price <= 300000 THEN 0.20
    WHEN ft.price > 300000 AND ft.price <= 500000 THEN 0.25
    ELSE 0.30
  END AS nett_profit,

  ft.rating AS rating_transaksi

FROM
  `Rakamin_KF_Analytics.kimia_farma.kf_final_transaction` ft
LEFT JOIN
  `Rakamin_KF_Analytics.kimia_farma.kf_product` p
  ON ft.product_id = p.product_id
LEFT JOIN
  `Rakamin_KF_Analytics.kimia_farma.kf_kantor_cabang` kc
  ON ft.branch_id = kc.branch_id;
