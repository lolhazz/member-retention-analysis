# Why are members leaving? Customer retention analysis

**87.5% of a retailer's 2022 members never ordered again. I picked a group to win back and designed the test to check it.**

Hassan Amin · Junior data analyst · Data analytics bootcamp, iO-Sphere

[Slide deck (7 pages)](docs/deck.pdf) · [One-page summary](docs/one-page-summary.pdf) · [SQL](sql/)

![Power BI dashboard: member retention and win-back](images/powerbi_dashboard.png)

## The result

| | |
|---|---|
| Members analysed | 96,635 |
| Did not order again in 2023 | 87.5% |
| Group to target | 7,123 members: 2 orders in 2022, last one July to December |
| Their return rate | 22.9%, against 12.5% for all members |
| Recommendation | Randomised test of a 10% coupon, 1,188 members per group |

## What I did

- **Defined the problem:** fixed what "member" and "left" mean before counting anything.
- **Built the cohort in SQL** (BigQuery), keeping members with no profile through a `LEFT JOIN`.
- **Checked confounders:** compared recency, coupons and profile status at the same number of orders.
- **Tested my own rule honestly:** it is 83.5% accurate, worse than the 87.5% from guessing "everyone leaves". So I use it to choose a campaign group, not to judge individuals.
- **Avoided leakage:** left out fields that use 2023 information.
- **Designed the experiment:** same email to both groups, coupon to one; success is a fall in leave rate from 77% to 72% over 12 months (5% significance, 80% power), watching margin, unsubscribes and returns.

## Findings

1. Members with more orders left less: 90.1% with one order, 50.1% with five or more.
2. Recent buyers left less at every order count. For two-order members: 77.1% against 85.3%.
3. Coupon use is inconclusive once order count is held fixed.

## What I could not answer

- **Why people left.** The data records orders, not reasons.
- **The profile gap.** Members with a profile left far more (94.2% against 74.4%). Every profiled member registered in 2022, but the others have no registration date, so the cause is still open. I would take this to the data owner first.
- **Guests**, who cannot be followed between years.

## About the data

Prism is a simulated online retailer used on the bootcamp. The dataset belongs to the course and is not included.

**Tools:** SQL (BigQuery), Excel, Power BI.
