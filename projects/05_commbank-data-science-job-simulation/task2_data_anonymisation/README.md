# Task 2. Customer Data Anonymisation

## Background

InsightSpark's data scientists need customer data to find patterns, relationships and trends. That data holds personal and financial details that must not be shared. The goal is an anonymised dataset that protects each customer's identity but still keeps its value for analysis.

Deleting every personal column would protect privacy but leave little to analyse. Instead, each column gets the privacy technique that fits it best.

**Dataset:** `mobile_customers_anonymised.xlsx`, with 18 columns, including names, emails, addresses, birthdates, salaries and credit card details.

## Privacy techniques

| Technique | What it does | Example |
|---|---|---|
| Redaction | Removes a column completely | customer_id is dropped |
| Masking | Hides most characters but keeps the format | `marcus58@hotmail.com` becomes `m*******@hotmail.com` |
| Fake values | Replaces real values with realistic fake ones | A real name becomes a random fake name |
| Noise | Shifts a value by a small random amount | A birthdate moves by up to 180 days |
| Binning | Groups exact values into ranges | Age 37 becomes "35-44 Mid-career" |
| Tokenisation | Swaps each unique value for a random code | "Fisheries officer" becomes `JOB_00557` everywhere it appears |

## What I did to each column

| Column | Technique | Result |
|---|---|---|
| customer_id | Redaction | Removed |
| current_location | Redaction | Removed |
| username | Masking | First letter kept, rest hidden |
| email | Masking | First letter and domain kept, rest hidden |
| credit_card_number | Masking | Only the last 4 digits shown |
| credit_card_security_code | Masking | Replaced with `***` |
| name | Fake values | Random fake name, matching the gender column |
| address | Fake values | Random fake address |
| residence | Fake values | Random fake address |
| date_registered | Noise | Shifted by up to 30 days either way |
| birthdate | Noise | Shifted by up to 180 days either way |
| age | Binning | 6 age groups |
| salary | Binning | 6 income groups |
| credit_card_provider | Tokenisation | `PROVIDER_00001` and so on |
| credit_card_expire | Tokenisation | `EXPIRY_00001` and so on |
| employer | Tokenisation | `EMPLOYER_00001` and so on |
| job | Tokenisation | `JOB_00001` and so on |
| gender | Kept | Useful for demographic analysis |

### Bins

| Age | Group | | Annual salary | Group |
|---|---|---|---|---|
| 18 to 24 | Young adult | | Below 30,000 | Low income |
| 25 to 34 | Early career | | 30,000 to 59,999 | Lower-middle income |
| 35 to 44 | Mid-career | | 60,000 to 89,999 | Middle income |
| 45 to 54 | Established | | 90,000 to 119,999 | Upper-middle income |
| 55 to 64 | Mature adult | | 120,000 to 149,999 | High income |
| 65 and over | Senior | | 150,000 and over | Very high income |

## How the workbook works

[`anonymisation_workbook.xlsx`](anonymisation_workbook.xlsx) is the working file. Every value on the **Anonymised** tab is a formula that reads the matching row of the **Original** tab and applies a technique.

| Tab | Purpose |
|---|---|
| Instructions | The technique used for each column and the steps to finish |
| Anonymised | The output. 16 columns of formulas |
| Original | The raw data, unchanged |
| Bins | Age and salary groups. Editing this table changes the groups everywhere |
| Tokens | Lookup tables matching each real value to its token |
| FakeData | Lists of first names, last names, streets, cities and states |

### The formulas

**Masking**

```
username:      =LEFT(Original!C2,1)&REPT("*",LEN(Original!C2)-1)
email:         =LEFT(Original!G2,1)&REPT("*",FIND("@",Original!G2)-2)&MID(Original!G2,FIND("@",Original!G2),100)
card number:   =REPT("*",LEN(Original!P2)-4)&RIGHT(Original!P2,4)
security code: ="***"
```

`REPT("*", n)` repeats a star n times. `FIND("@", ...)` locates the @ so the domain can be kept.

**Noise**

```
date_registered: =Original!B2+RANDBETWEEN(-30,30)
birthdate:       =Original!H2+RANDBETWEEN(-180,180)
```

Excel stores dates as day numbers, so adding a number shifts the date by that many days.

**Binning**

```
age:    =LOOKUP(Original!M2,Bins!$A$3:$A$8,Bins!$C$3:$C$8)
salary: =LOOKUP(Original!N2,Bins!$A$13:$A$18,Bins!$C$13:$C$18)
```

`LOOKUP` finds the largest starting value that is less than or equal to the age or salary, then returns its group.

**Tokenisation**

```
job: =INDEX(Tokens!$K$2:$K$640,MATCH(Original!L2,Tokens!$J$2:$J$640,0))
```

`MATCH` finds the row of the real job in the token table. `INDEX` returns the token on that row. Because the same job always finds the same row, every "Fisheries officer" gets the same token, and counts stay exactly the same.

To build each token table, I copied the column, removed duplicates, added a `RAND()` column, sorted by it to shuffle the list, and then numbered the rows. Shuffling means token numbers say nothing about alphabetical order.

**Fake values**

```
name: =IF(Original!E2="M", INDEX(male names, RANDBETWEEN(1,60)), INDEX(female names, RANDBETWEEN(1,60))) & " " & INDEX(last names, RANDBETWEEN(1,99))
```

`RANDBETWEEN` picks a random position in a list on the FakeData tab, and `INDEX` returns the name at that position. Addresses are built the same way from a random house number, street, street type, city, state and postcode.

## Data quality fix

The `credit_card_expire` column should hold values like "01/32" (January 2032). Excel had turned 90% of them into dates, so "10/27" (October 2027) became 27 October 2023. Without a fix, the same expiry stored two ways would get two different tokens.

The expiry formula turns those dates back into MM/YY before looking up the token.

```
=INDEX(Tokens!$E$2:$E$122, MATCH(IF(ISNUMBER(Original!R2), TEXT(MONTH(Original!R2),"00")&"/"&TEXT(DAY(Original!R2),"00"), Original!R2), Tokens!$D$2:$D$122, 0))
```

## Finishing steps

1. **Freeze the random values:** `RANDBETWEEN` gives new values every time the sheet recalculates. I copied the Anonymised tab and used Paste Special > Values only.
2. **Remove the sensitive tabs:** The Original tab holds the real data, and the Tokens tab links every token back to a real value. Neither should go to the partner.
3. **Save as CSV:** The result is [`mobile_customers_anonymised.csv`](mobile_customers_anonymised.csv).

The workbook in this folder keeps all its tabs so the process stays visible. Because its formulas are live, its random values change whenever it recalculates and won't exactly match the frozen CSV.


