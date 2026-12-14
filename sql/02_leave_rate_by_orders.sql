-- Finding 1: leave rate falls as 2022 order count rises.
SELECT
  CASE WHEN orders_2022 >= 5 THEN '5+' ELSE CAST(orders_2022 AS STRING) END AS orders_band,
  COUNT(*) AS members,
  COUNTIF(left_2023 = 1) AS left_members,
  ROUND(100 * COUNTIF(left_2023 = 1) / COUNT(*), 2) AS left_pct
FROM `prism_acquire.member_cohort_2022`
GROUP BY orders_band
ORDER BY orders_band;
