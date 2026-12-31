# Marketing Campaign Performance Analysis

**Kevin Alvarez** · Python · pandas · NumPy · SQLite · SQL · Matplotlib · Seaborn

Which customers accepted marketing offers, and where would a retailer benefit from testing a change? I cleaned 2,240 customer records and compared six campaigns, six product categories and three purchasing channels.

[Analysis notebook](notebooks/01_marketing_campaign_analysis.ipynb) · [Data quality comparison](reports/data_quality_comparison.csv) · [SQL queries](sql/) · [Cleaned data](data/processed/marketing_campaign_cleaned.csv)

## What I found

**609 customers (27.19%) accepted at least one offer.** Together they recorded 1,001 acceptances because some customers accepted multiple offers. The last campaign recorded 334 acceptances, twice the 167 recorded for Campaign 4.

![Recorded acceptance across six campaigns, led by the last campaign at 14.91%](reports/figures/02_campaign_acceptance_rates.png)

I divided each campaign's acceptances by all 2,240 customers. The dataset does not identify who received each offer, so these percentages describe the full sample. They cannot establish how many additional sales a campaign generated.

## How I cleaned the data

I kept an untouched copy of the [source file](data/raw/marketing_campaign.csv) and documented each decision in the notebook. The aim was to keep useful purchase and campaign records even when a demographic field was unreliable.

| Check | Finding | Decision |
|---|---|---|
| Customer identity | 2,240 distinct IDs across 2,240 rows | Retained every customer and added a unique index in SQLite |
| Household income | 24 missing values (1.07%) | Left them missing and excluded them from income analysis |
| Enrolment dates | Day-month-year text | Parsed all 2,240 dates successfully |
| Age at enrolment | Three estimates above 100 | Flagged these records and left their calculated ages and age groups blank |
| Marital status | Seven unclear entries across three labels | Grouped them as Unknown and preserved the original labels in the raw file |
| Constant fields | Two columns had one value each | Removed both from the analytical table |
| Income outliers | Eight values above the IQR threshold | Retained all original values and assessed the influence of the largest separately |

I standardised column names, calculated approximate age at enrolment and added two quality flags. I then derived six measures covering spending, purchase counts, age groups, campaign acceptance counts, any acceptance and recorded children and teenagers at home. The final table contains **2,240 rows and 36 columns**.

[Original quality report](reports/data_quality_before.csv) · [Final quality report](reports/data_quality_after.csv) · [Income outlier chart](reports/figures/01_income_outliers_before_cleaning.png)

## Five business questions

| Question and SQL | Finding |
|---|---|
| [Which campaign had the highest recorded acceptance rate?](sql/01_campaign_performance.sql) | The last campaign led at 14.91%. Campaign 2 recorded 1.34%. |
| [Which age group engaged most?](sql/02_age_group_analysis.sql) | The 65+ group had the highest rate (28 of 78, 35.90%). The 35–44 group had the most customers accepting an offer (186 of 746). |
| [How did spending vary with income?](sql/03_income_analysis.sql) | The 75,000–99,999 band had the highest average two-year spending (1,450.36) and engagement (60.12%) among the five bands. |
| [Which products accounted for most spending?](sql/04_product_performance.sql) | Wine and meat accounted for 77.73% of the 1,356,988 recorded across six categories. |
| [Which channel recorded the most purchases?](sql/05_channel_analysis.sql) | Stores accounted for 12,970 of 28,083 purchases (46.18%), followed by the website (32.58%) and catalogue (21.23%). |

Engagement means accepting at least one of the six offers. Customers can use several channels. I excluded discounted purchases from the channel total because they can overlap with store, web or catalogue purchases.

## Why the cleaning decisions mattered

The largest reported income was 666,666. I could not verify whether it was an error. With all 2,216 reported incomes, Pearson's correlation between income and spending was **0.6676**. Excluding that one observation increased it to **0.7927** across 2,215 customers. The analysis shows how much a single value can influence the result. The scatter plot also shows variation that a straight line misses.

![Income and two-year spending for 2,215 customers excluding the flagged observation](reports/figures/04_income_spending_relationship.png)

<details>
<summary>View the age, product and channel charts</summary>

![Engagement by approximate age at enrolment for 2,237 customers](reports/figures/03_age_group_engagement.png)

![Wine and meat lead recorded spending across six product categories](reports/figures/05_product_category_performance.png)

![Purchases across stores, the website and catalogues](reports/figures/06_purchasing_channel_performance.png)

</details>

## What I would test next

1. **Repeat website purchases.** Nearly as many customers used the website (97.81%) as physical stores (99.33%), yet customers averaged 4.08 web purchases and 5.79 store purchases. Test a follow-up message against a randomised holdout and compare repeat orders over the same period.
2. **Offer targeting.** Test a revised offer among customers aged 35–44 at enrolment. This was the largest group, with engagement below the 27.18% average for customers with valid ages. Track incremental acceptance and margin before expanding the test.

The data are historical. Enrolment dates range from July 2012 to June 2014. Age at enrolment may differ from age at the time of an offer. The source does not specify currency, campaign exposure, costs or margins. These findings describe associations and cannot establish profitability.

## Reproduce the analysis

1. Open the repository root in VS Code with the Python and Jupyter extensions installed.
2. With uv installed, run `uv sync --locked` to install the dependencies recorded in [uv.lock](uv.lock). The analysis used Python 3.13.9.
3. Open the [notebook](notebooks/01_marketing_campaign_analysis.ipynb), select the project's `.venv` kernel and run all cells in order. The notebook reads the tab-separated source file and regenerates the processed data, database table, reports, SQL files and charts.
4. To review the queries separately, open [marketing_campaign.db](data/database/marketing_campaign.db) in a SQLite client and execute the files in [sql/](sql/) against the `marketing_customers` table.

I checked that Python and SQLite agreed on 1,001 campaign acceptances, 1,356,988 in spending and 28,083 purchases. The channel percentages sum to 99.99% after rounding.

## Data source

[Customer Personality Analysis on Kaggle](https://www.kaggle.com/datasets/imakash3011/customer-personality-analysis), published by Akash Patel. The data card credits Dr Omar Romero-Hernandez and lists the dataset under CC0. This is an independent portfolio project.
