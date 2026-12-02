# Task 1. Supermarket Transactions Analysis

## Background

Before InsightSpark can access CBA's data, the team lead asked for a check on a sample of the database. The sample, `supermarket_transactions.csv`, holds three years of transactions from supermarkets across Australia. Each row is one product line in one transaction.

The task asks three questions.

1. Across locations, how many apples were purchased in cash?
2. How much total cash was spent on these apples?
3. Across all payment methods, how much money was spent at the Bakershire store by non-member customers?

The task suggests Excel or LibreOffice Calc. Both work well here, because the questions only need filtering and summing.

## Columns used

| Field | What it holds |
|---|---|
| `product_name` | Product sold, for example apple |
| `payment_method` | How the customer paid, for example cash |
| `quantity` | Number of units bought |
| `unit_price` | Price of one unit |
| `total_amount` | Total paid for the line |
| `store` | Store location, for example Bakershire |
| `customer_type` | member or non-member |

## Method

I answered each question in two ways. The filter method is visual and easy to check. The formula method gives the answer in one cell, regardless of which filters are on. Getting the same answer both ways confirms the result.

In the formulas below, the column names stand in for the matching column ranges in the sheet, for example `quantity` means the whole quantity column.

### Setup

1. Open `supermarket_transactions.csv` in LibreOffice Calc.
2. Select the header row.
3. Turn on **Data > AutoFilter**, which adds a dropdown to each column header.

### Question 1. Apples bought with cash

**Filter method**

1. Filter `product_name` to **apple**.
2. Filter `payment_method` to **cash**.
3. Sum the visible quantities.

```
=SUBTOTAL(9, quantity)
```

`SUBTOTAL` with code 9 sums only the rows you can see. A plain `SUM` would also count the hidden rows.

**Formula method**

```
=SUMIFS(quantity, product_name, "apple", payment_method, "cash")
```

**Answer: 117 apples**

### Question 2. Cash spent on those apples

**Filter method.** Keep the same two filters and sum the visible `total_amount` cells.

```
=SUBTOTAL(9, total_amount)
```

**Formula method**

```
=SUMIFS(total_amount, product_name, "apple", payment_method, "cash")
```

**Answer: $537.03**

### Question 3. Non-member spending at Bakershire

**Filter method**

1. Clear all filters first. A leftover filter from Question 2 would change the answer without warning.
2. Filter `store` to **Bakershire**.
3. Filter `customer_type` to **non-member**.
4. Sum the visible `total_amount` cells.

**Formula method**

```
=SUMIFS(total_amount, store, "Bakershire", customer_type, "non-member")
```

Payment method has no filter here, because the question covers all payment methods.

**Answer: $2,857.51**

## Results

| # | Question | Filters | Measure | Answer |
|---|---|---|---|---|
| 1 | Apples bought with cash | product = apple, payment = cash | Sum of quantity | **117 apples** |
| 2 | Cash spent on those apples | product = apple, payment = cash | Sum of total_amount | **$537.03** |
| 3 | Non-member spending at Bakershire | store = Bakershire, customer = non-member | Sum of total_amount | **$2,857.51** |


## Formula reference

| SUBTOTAL code | Operation |
|---|---|
| 1 | AVERAGE |
| 2 | COUNT (numbers only) |
| 3 | COUNTA (any non-empty cell) |
| 4 | MAX |
| 5 | MIN |
| 9 | SUM |

| Goal | Formula pattern |
|---|---|
| Sum with conditions | `=SUMIFS(sum_range, range1, "value1", range2, "value2")` |
| Count with conditions | `=COUNTIFS(range1, "value1", range2, "value2")` |
| Multiply two columns, then sum with conditions | `=SUMPRODUCT((range1="value1") * (range2="value2") * colA * colB)` |
| Sum only visible rows | `=SUBTOTAL(9, range)` |
