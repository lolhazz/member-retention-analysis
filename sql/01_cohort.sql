-- Member cohort: registered customers with at least one order in 2022.
-- "Left" = no order at all in 2023. BigQuery Standard SQL.
-- Expected: 96,635 rows, 84,547 with left_2023 = 1.
SELECT
  t.user_crm_id,
  COUNTIF(t.date BETWEEN '2022-01-01' AND '2022-12-31') AS orders_2022,
  ROUND(SUM(IF(t.date BETWEEN '2022-01-01' AND '2022-12-31', t.transaction_revenue, 0)), 2) AS revenue_2022,
  MAX(IF(t.date BETWEEN '2022-01-01' AND '2022-12-31', EXTRACT(MONTH FROM t.date), NULL)) AS last_order_month_2022,
  COUNTIF(t.date BETWEEN '2022-01-01' AND '2022-12-31' AND t.transaction_coupon IS NOT NULL) AS coupon_orders_2022,
  MAX(IF(u.user_crm_id IS NULL, 0, 1)) AS has_profile,
  MAX(u.opt_in_status) AS opt_in_status,
  IF(COUNTIF(t.date BETWEEN '2023-01-01' AND '2023-12-31') = 0, 1, 0) AS left_2023
FROM `prism_acquire.transactions` AS t
LEFT JOIN `prism_acquire.users` AS u   -- LEFT JOIN keeps members with no profile
  ON u.user_crm_id = t.user_crm_id
WHERE t.user_crm_id IS NOT NULL        -- guests cannot be followed year to year
GROUP BY t.user_crm_id
HAVING orders_2022 > 0;
