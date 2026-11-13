# Customer Segmentation Project (RFM, SQL + Python)

## Objective
Group customers based on purchasing behavior to inform marketing strategy and improve engagement.

## Dataset
- Source: [Kaggle](https://www.kaggle.com/datasets/carrie1/ecommerce-data). Every purchase from a UK online gift store, December 2010 to December 2011.
- Size: 541,909 rows, 4,334 customers after cleaning
- Key columns: InvoiceNo, CustomerID, InvoiceDate, Quantity, UnitPrice, Country

## Tools & Libraries
- SQL (SQLite)
- Python (pandas, matplotlib, sqlite3)
- Jupyter Notebook

## Steps Taken
1. **Data Cleaning:**
   - Removed rows with no customer ID, duplicate rows, cancelled orders, returns, and postage or fee lines
   - Loaded the clean data into a SQLite database
2. **RFM Analysis in SQL:** Calculated three numbers for each customer with one `GROUP BY` query
   - Recency: days since last purchase
   - Frequency: number of orders
   - Monetary: total spend
3. **Segmentation in SQL:** Sorted customers into 5 segments with a `CASE WHEN` rule

   | Segment | Bought in last 90 days? | Orders |
   |---|---|---|
   | VIP | Yes | 10 or more |
   | Loyal | Yes | 3 to 9 |
   | New and occasional | Yes | 1 or 2 |
   | At risk | No | 3 or more |
   | Lapsed | No | 1 or 2 |

4. **Visualization:** Charted each segment's share of customers and revenue, and the typical customer in each group
5. **Insights & Recommendations:** Matched each segment to a marketing action

## Key Results

| Segment | Customers | Share of revenue | Typical orders | Typical spend | Last purchase (typical) |
|---|---|---|---|---|---|
| VIP | 379 (9%) | 51% | 14 | £5,181 | 8 days ago |
| Loyal | 1,341 (31%) | 29% | 4 | £1,423 | 23 days ago |
| New and occasional | 1,165 (27%) | 9% | 1 | £371 | 38 days ago |
| At risk | 278 (6%) | 5% | 4 | £986 | 138 days ago |
| Lapsed | 1,171 (27%) | 7% | 1 | £302 | 225 days ago |

"Typical" means the median customer in that segment.

![Customers vs revenue](images/01_customers_vs_revenue.png)

![Segment map](images/02_segment_map.png)

![Segment profiles](images/03_segment_profiles.png)

## Insights & Recommendations
- **VIP:** 9% of customers bring in half of all revenue. Start a VIP program with early access and a personal contact.
- **Loyal:** Steady buyers and 29% of revenue. Use loyalty points and bundle deals to move them up to VIP.
- **New and occasional:** 72% made their first purchase in the last 3 months. Send welcome emails and a discount on the second order.
- **At risk:** Used to buy often but have gone quiet. They spent about £1,000 each, a personal win back offer would be worth a try.
- **Lapsed:** One order, months ago. Send one or two low cost win back email and stop there if they do not reply.

**Limits:** The cutoffs (90 days, 3 and 10 orders) are simple rules, so different cutoffs would move some customers between groups. The data covers one year from one store.

## Key Takeaways
- Applied RFM analysis to real e-commerce transactions using SQL.
- Learned that simple, clear rules can produce segments a marketing team can act on right away.
- Learned to communicate segment insights clearly to non-technical stakeholders.

## How to Run
```bash
pip install -r requirements.txt
jupyter notebook customer_segmentation.ipynb
```
The notebook builds the SQLite database (`data/retail.db`) on the first run.
