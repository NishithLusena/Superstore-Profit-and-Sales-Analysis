# Superstore-Profit-and-Sales-Analysis
## About This Project

I analyzed the public Sample Superstore dataset from Kaggle.com (9,975 retail orders) to figure out which products and locations were actually making money versus losing money.

## What I Did

* **Cleaned the data in Google Sheets:** Checked all columns for missing values (COUNTBLANK), removed trailing empty rows, checked for duplicates, and added a Profit Margin column (=Profit / Sales).

* **Created a Pivot Table:** Grouped sales, profit, and average discounts by product sub-category and region to find where money was being lost.
* **Verified findings with SQL:** Imported the cleaned dataset into SQLite and wrote `GROUP BY` queries ([analysis.sql](analysis.sql)) to double-check profit margins, regional discount impacts on tables, and loss-making states.
* **Built an interactive dashboard in Google Data Studio:** Connected the cleaned sheet to visualize total sales, profit, margins, and regional performance with filters for Region and Category.
Interactive Dashboard: [![View Live Report on Google Data Studio](dashboard_preview.png)](https://datastudio.google.com/s/mdCxOanILng)

## Key Findings

Tables lose the most money: Even though Tables brings in high sales, it has the largest net profit loss—mainly because average discounts on tables are much higher than on profitable items.

Location matters: Certain regions are losing money despite strong order volume, while the West region stays consistently profitable.
