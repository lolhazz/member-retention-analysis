-- Rule: predict "stays" only for 2 orders with the last one in Jul-Dec 2022.
-- Uses only information known on 31 December 2022.
WITH scored AS (
  SELECT
    left_2023,
    orders_2022 = 2 AND last_order_month_2022 >= 7 AS in_target
  FROM `prism_acquire.member_cohort_2022`
)
SELECT
  COUNTIF(in_target) AS target_group,
  ROUND(100 * COUNTIF(in_target AND left_2023 = 0) / COUNTIF(in_target), 2) AS target_return_pct,
  ROUND(100 * COUNTIF(left_2023 = 0) / COUNT(*), 2) AS overall_return_pct,
  ROUND(100 * COUNTIF((in_target AND left_2023 = 0) OR (NOT in_target AND left_2023 = 1)) / COUNT(*), 2) AS rule_accuracy_pct,
  ROUND(100 * COUNTIF(left_2023 = 1) / COUNT(*), 2) AS baseline_accuracy_pct
FROM scored;
