# Commonwealth Bank Introduction to Data Analysis Simulation

My work from the [Commonwealth Bank Introduction to Data Analysising job simulation](https://www.theforage.com/virtual-experience/smwfytX3mcLboA9bf/commonwealth-bank/) on Forage.

## About the program

Commonwealth Bank (CBA) is working with InsightSpark, a data science partner, on a platform that combines CBA's transaction data with open source data. The goal is to give insights to businesses, governments and investors across Australia. The data analysis team builds the pipelines, prepares the data and makes sure it can be shared safely.

The simulation has four tasks. Each one is a step a data analyst takes before a partner can use the data.

| Task | Topic | What I did | Main tool |
|---|---|---|---|
| [1. Data analysis](task1_data_analysis/) | Structured data | Answered three business questions from supermarket transaction data | Excel / LibreOffice Calc |
| [2. Data anonymisation](task2_data_anonymisation/) | Data privacy | Anonymised a 10,000 row customer dataset while keeping it useful for analysis | Excel |
| [3. Social media proposal](task3_social_media_proposal/) | Unstructured data | Analysed 60 social media posts and wrote a proposal for InsightSpark | Excel |
| [4. Database design](task4_database_design/) | Database design | Designed a relational database for tweets, replies, quote posts and mentions | Microsoft design guidelines |

## How I show my process

All of the work was done in a spreadsheet, with workbooks as evidence.

* **Every number comes from a visible formula.** Open any workbook and click a cell to see how its value was calculated.
* **Each task folder has its own README** explaining the question, the steps I took, the formulas I used and the result.
* **The database design includes a diagram**

## Key results

* **Task 1.** 117 apples were bought with cash, for $537.03 in total. Non-member customers spent $2,857.51 at the Bakershire store.
* **Task 2.** Every column of the customer data was anonymised with one of six privacy techniques. Tokenised columns keep their exact original distributions, so analysts can still find patterns.
* **Task 3.** Scam education posts drew the most engagement. Customer sentiment was much more negative than overall sentiment suggested, because CommBank's own posts were never negative. 9 of the 11 posts needing a reply arrived outside office hours.
* **Task 4.** A five table design stores each user and hashtag once and links tweets, replies, quotes and mentions through keys.

## Skills Gained

**Data analysis**
* Filtering and summarising data in Excel and LibreOffice Calc
* Conditional formulas, including SUMIFS, SUMPRODUCT, COUNTIFS, AVERAGEIFS and SUBTOTAL
* Lookups with INDEX and MATCH, ranking with LARGE, and correlation with CORREL

**Data privacy**
* Classifying fields as direct identifiers, indirect identifiers or useful attributes
* Redaction, masking, fake values, noise, binning and tokenisation
* Balancing privacy against analytical value, and understanding re-identification risk
* Finding and fixing data quality problems

**Unstructured data**
* Analysing social media posts by topic, engagement, sentiment and timing
* Mapping social media data to the fields available through the X API
* Turning findings into a business proposal for marketing, customer service and product teams

**Database design**
* Designing relational tables, fields, data types and primary keys
* Modelling one to many, many to many and self referencing relationships
* Reducing duplicate data and protecting data integrity

**Communication**
* Writing clear, plain language reports for non-technical readers

## Repository structure

```
commbank-data-analysising-simulation/
├── README.md
├── task1_data_analysis/
│   └── README.md                        questions, steps, formulas and answers
├── task2_data_anonymisation/
│   ├── README.md                        techniques, formulas and checks
│   ├── anonymisation_workbook.xlsx      the working file, every value is a formula
│   └── mobile_customers_anonymised.csv  the final shareable dataset
├── task3_social_media_proposal/
│   ├── README.md                        analysis summary and full proposal
│   └── social_media_analysis.xlsx       dataset plus five formula analysis tabs
└── task4_database_design/
    └── README.md                        tables, keys, relationships and diagram
```

## Note on the data

All datasets come from the Forage simulation and are simulated for training. They are not real Commonwealth Bank customers, transactions or social media posts. This project is not affiliated with or endorsed by Commonwealth Bank.
