# Marketing Channel Performance Analysis (H1 2025)

**Which paid marketing channels are worth the money, and how should the next half's budget be split?**

This project joins daily ad spend with user signups for Robinhood, January to June 2025, to show what the marketing spend bought. It ends with a budget recommendation for H2 2025.

**Tools:** Python (pandas), PostgreSQL, Power BI

> This project uses a practice dataset and is not affiliated with Robinhood.
>
> Amounts are shown with the ₹ symbol. The source data is in US dollars and has not been converted.

## Key findings

- **Paid ads returned ₹0.56 for every ₹1 spent** within 90 days of signup: ₹1,24,886 spent, ₹69,444 in revenue.
- **Only two of six campaigns earned back their cost:** `brand_search` (ROAS 1.91) and `retargeting` (ROAS 1.34).
- **Cheap signups can mislead.** `prospecting_video` is the 2nd cheapest campaign per signup (₹5.23) but 5th per paying subscriber (₹159.23).
- **Display bought almost nothing:** 8 paying subscribers for ₹16,455. It stopped on 14 May 2025, with no spend in June.
- **Referral signups convert at 19.9%**, twice the rate of organic signups (9.8%).

## Recommendation

Keep the H2 budget at the H1 level (₹1,24,886), but move money from display and video into search, retargeting and affiliate.

| Channel | H1 share | H2 share |
| --- | ---: | ---: |
| Paid search | 37% | **48%** |
| Paid social | 38% | **33%** |
| Affiliate | 12% | **19%** |
| Display | 13% | **0%** |

If H1 costs hold, this gives about **2,166 paying subscribers, up 28% from 1,698**, for the same money.

## Dashboard

The Power BI report has five pages: [MarketingChannelPerformance.pbix](PowerBI/MarketingChannelPerformance.pbix)

### Overview
Paid search brings 53% of paying subscribers from 37% of the spend. Display takes 13% of the spend and brings 0.5%.

![Overview page](Output/Screenshots/1_overview.png)

### Campaign performance
Green campaigns earned back their cost. Red ones are the weakest.

![Campaign performance page](Output/Screenshots/2_campaign_performance.png)

### Signup vs paying
`prospecting_video` (blue) looks cheap per signup but is expensive per paying subscriber.

![Signup vs paying page](Output/Screenshots/3_signup_vs_paying.png)

### Paid vs unpaid
Referral converts almost as well as paid search. Most subscribers in every channel except display choose the monthly plan.

![Paid vs unpaid page](Output/Screenshots/4_paid_vs_unpaid.png)

### Trends
Display spend ends in May. The cost chart leaves out `display_network` because its very high values would flatten the other lines.

![Trends page](Output/Screenshots/5_trends.png)

## Results

### Channels

| Channel | Spend | CTR | CPC | Signups | Paying subs | Cost per signup | Cost per paying sub | ROAS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Paid search | ₹46,136 | 2.94% | ₹1.35 | 4,185 | 897 | ₹11.02 | ₹51.43 | 0.79 |
| Paid social | ₹46,903 | 1.26% | ₹0.55 | 8,949 | 631 | ₹5.24 | ₹74.33 | 0.56 |
| Affiliate | ₹15,392 | 1.10% | ₹1.99 | 864 | 162 | ₹17.82 | ₹95.02 | 0.41 |
| Display | ₹16,455 | 0.12% | ₹2.10 | 268 | 8 | ₹61.40 | ₹2,056.83 | 0.03 |
| **Paid total** | **₹1,24,886** | **0.89%** | **₹0.92** | **14,266** | **1,698** | **₹8.75** | **₹73.55** | **0.56** |

### Campaigns

| Campaign | Spend | CTR | CPC | Signups | Paying subs | Cost per signup | Cost per paying sub | ROAS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `brand_search` | ₹10,197 | 4.51% | ₹0.84 | 2,177 | 465 | ₹4.68 | ₹21.93 | 1.91 |
| `retargeting` | ₹12,987 | 1.59% | ₹0.75 | 2,465 | 418 | ₹5.27 | ₹31.07 | 1.34 |
| `generic_search` | ₹35,939 | 2.47% | ₹1.62 | 2,008 | 432 | ₹17.90 | ₹83.19 | 0.47 |
| `finance_blogs` | ₹15,392 | 1.10% | ₹1.99 | 864 | 162 | ₹17.82 | ₹95.02 | 0.41 |
| `prospecting_video` | ₹33,916 | 1.20% | ₹0.50 | 6,484 | 213 | ₹5.23 | ₹159.23 | 0.26 |
| `display_network` | ₹16,455 | 0.12% | ₹2.10 | 268 | 8 | ₹61.40 | ₹2,056.83 | 0.03 |

ROAS is first-90-day revenue divided by spend. A value of 1.0 means the campaign earned back its cost.

### Paid vs unpaid

| Channel | Type | Signups | Paying subs | Conversion | Revenue per signup |
| --- | --- | ---: | ---: | ---: | ---: |
| Paid search | Paid | 4,185 | 897 | 21.43% | ₹8.70 |
| Referral | Unpaid | 1,063 | 212 | 19.94% | ₹8.91 |
| Affiliate | Paid | 864 | 162 | 18.75% | ₹7.31 |
| Organic | Unpaid | 3,511 | 345 | 9.83% | ₹4.12 |
| Paid social | Paid | 8,949 | 631 | 7.05% | ₹2.93 |
| Display | Paid | 268 | 8 | 2.99% | ₹2.01 |

The paid social average hides a big gap: `retargeting` converts at 16.96%, but `prospecting_video` at only 3.29%.

## Main metric: cost per paying subscriber

Channels should be judged on **cost per paying subscriber**, not cost per signup. Accounts are free to open, so a cheap signup does not mean revenue.

The choice changes the ranking:

- **By channel:** paid social is cheapest per signup (₹5.24), but paid search is cheapest per paying subscriber (₹51.43).
- **By campaign:**

| Campaign | Rank by cost per signup | Rank by cost per paying sub | Change |
| --- | ---: | ---: | --- |
| `brand_search` | 1 | 1 | Same |
| `prospecting_video` | 2 | 5 | Down 3 |
| `retargeting` | 3 | 2 | Up 1 |
| `finance_blogs` | 4 | 4 | Same |
| `generic_search` | 5 | 3 | Up 2 |
| `display_network` | 6 | 6 | Same |

ROAS is used alongside it to check whether a campaign earned back its cost.

## H2 2025 budget plan

### Why each budget changes

| Campaign | H1 → H2 share | Reason |
| --- | --- | --- |
| `brand_search` | 8% → 10% | Best return. Only a small increase, because it depends on how many people already search for Robinhood |
| `generic_search` | 29% → 38% | ₹83 per paying subscriber, and it brings in high volume |
| `retargeting` | 10% → 16% | Earned back its cost |
| `finance_blogs` | 12% → 19% | Almost 1 in 5 signups becomes a paying subscriber |
| `prospecting_video` | 27% → 17% | Many signups, but only 3% pay |
| `display_network` | 13% → 0% | 8 paying subscribers for ₹16,455 |

### Expected result

This uses the same total budget and assumes each campaign's H1 costs stay the same.

| Campaign | H2 budget | Expected paying subs | Expected 90-day revenue |
| --- | ---: | ---: | ---: |
| `generic_search` | ₹47,457 | 570 | ₹22,370 |
| `finance_blogs` | ₹23,728 | 250 | ₹9,737 |
| `prospecting_video` | ₹21,231 | 133 | ₹5,487 |
| `retargeting` | ₹19,982 | 643 | ₹26,789 |
| `brand_search` | ₹12,489 | 570 | ₹23,846 |
| `display_network` | ₹0 | 0 | ₹0 |
| **Total** | **₹1,24,886** | **2,166** | **₹88,228** |
| **Change from H1** | **0%** | **+28%** | **+27%** |

### Main risk

**Costs may rise as campaigns grow.** If the four growing campaigns cost 20% more per paying subscriber, the gain falls from 28% to about 8%. To manage this, raise budgets in steps, review cost per paying subscriber every month, and move money back if it climbs.

## How it was done

1. **Clean (Python).** Removed 7 duplicate rows from the spend data (1,046 to 1,039), built a shared `channel_key` because the files spell channels differently (`Paid Social` and `paid_social`), and checked nulls, dates, negative values and unmatched campaigns. No other problems were found.
2. **Analyse (PostgreSQL).** Built views for each metric. Spend and signups are each summed by campaign *before* they are joined, so that spend is not counted more than once. Ratios are calculated from totals, not by averaging averages.
3. **Visualise (Power BI).** Built a five-page report on top of the views.

The full requirements are in the [business requirements document](Business%20requirements%20document%20Marketing%20channel%20performance%20analysis.pdf).

## Project files

```
├── Data/
│   ├── Raw/                         Original CSV files
│   └── Processed/                   Cleaned CSV files
├── Notebooks/
│   ├── AdSpend_Data_cleaning.ipynb
│   └── Signups_Data_cleaning.ipynb
├── csvToPostgres.ipynb              Loads the cleaned files into PostgreSQL
├── Postgres_Analysis.sql            Tables and analysis views
├── PowerBI/                         Power BI report
└── Output/
    ├── Tables/                      Exported results
    └── Screenshots/                 Dashboard images
```
