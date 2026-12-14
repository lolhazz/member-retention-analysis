-- Finding 2: recent buyers leave less, compared at the same number of orders.
SELECT
  CASE WHEN orders_2022 >= 5 THEN '5+' ELSE CAST(orders_2022 AS STRING) END AS orders_band,
  IF(last_order_month_2022 <= 6, 'Jan-Jun', 'Jul-Dec') AS last_order_half,
  COUNT(*) AS members,
  ROUND(100 * COUNTIF(left_2023 = 1) / COUNT(*), 2) AS left_pct
FROM `prism_acquire.member_cohort_2022`
GROUP BY orders_band, last_order_half
ORDER BY orders_band, last_order_half;
