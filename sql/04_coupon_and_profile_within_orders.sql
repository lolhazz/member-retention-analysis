-- Confounder checks: coupon use and profile status at the same number of orders.
SELECT
  CASE WHEN orders_2022 >= 5 THEN '5+' ELSE CAST(orders_2022 AS STRING) END AS orders_band,
  IF(coupon_orders_2022 > 0, 'Coupon', 'No coupon') AS coupon_use,
  has_profile,
  COUNT(*) AS members,
  ROUND(100 * COUNTIF(left_2023 = 1) / COUNT(*), 2) AS left_pct
FROM `prism_acquire.member_cohort_2022`
GROUP BY orders_band, coupon_use, has_profile
ORDER BY orders_band, coupon_use, has_profile;
