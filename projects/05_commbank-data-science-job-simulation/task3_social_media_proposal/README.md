# Task 3. Social Media Data Proposal for InsightSpark

## Background

Tasks 1 and 2 used structured data, with neat rows and columns. Social media posts are unstructured. They mix free text, hashtags, links, mentions, images, timestamps and reactions. That makes them harder to store and analyse, but they show what customers think in their own words.

The task had two parts.

1. Explore a dataset of 60 simulated posts about CommBank, and review the X API documentation to see what data can be collected.
2. Write a proposal explaining how InsightSpark could use social media data about CommBank to extract insights and enrich its database.

**Resources reviewed**

* [X API documentation](https://docs.x.com/overview)
* [X API getting started guide (PDF)](https://cdn.theforage.com/vinternships/companyassets/2sNmYuurxgpFYawco/y2NzZJASdgERdYR4S/1675682056660/getting_started.pdf)
* [Twitter sentiment analysis overview (PDF)](https://cdn.theforage.com/vinternships/companyassets/2sNmYuurxgpFYawco/y2NzZJASdgERdYR4S/1784127137044/Twitter_Sentiment_Analysis_A_Brief_Overview_With_Real_Example.pdf)
* [Gramener sentiment analysis guide](https://blog.gramener.com/sentiment-analysis-guide/)

## How I analysed the data

[`social_media_analysis.xlsx`](social_media_analysis.xlsx) is the original dataset with five analysis tabs added. Every number in the proposal below comes from a formula on one of these tabs.

| Tab | Question | Main formulas |
|---|---|---|
| 1_Topics | Which topics appear most often, and how do people feel about each? | `COUNTIF`, `COUNTIFS`, `AVERAGEIF` |
| 2_Engagement | Which posts get the most engagement? | `LARGE`, `INDEX`, `MATCH`, `AVERAGEIFS`, `CORREL` |
| 3_Format | Does video or image content perform better than text? | `AVERAGEIFS` with two conditions |
| 4_Sentiment | Is sentiment different for customers and for CommBank? | `COUNTIFS` with `"<>CommBank"` |
| 5_Support | Which posts need a reply, and when do they arrive? | `COUNTIFS` on a helper `=HOUR()` column |

Example formulas:

```
Posts about a topic:              =COUNTIF(topic, "Digital banking")
Negative posts about a topic:     =COUNTIFS(topic, "Branch/ATM", sentiment_label, "Negative")
Customer sentiment only:          =COUNTIFS(sentiment_label, "Negative", author_type, "<>CommBank")
Top post by engagement:           =LARGE(total_engagements, 1)
Which post that is:               =INDEX(post_id, MATCH(LARGE(total_engagements, 1), total_engagements, 0))
Video engagement, CommBank only:  =AVERAGEIFS(engagement_rate, content_format, "Text + video", author_type, "CommBank")
Replies needed after 5pm:         =COUNTIFS(response_needed, "Yes", post_hour, ">=17")
```

Two choices made the analysis fairer.

1. **Engagement rate over raw totals:** Views and engagement have a correlation of 0.95, so posts that reach more people always collect more likes. Engagement rate (engagements divided by views) compares posts fairly.
2. **Customer sentiment kept apart from brand sentiment:** CommBank's own posts are never negative. Mixing them in makes customers look happier than they are.

## The proposal

### Background

InsightSpark wants to enrich its database with insights about Australian businesses and consumers. Public social media conversations about CommBank are a strong source. Customers post about problems the moment they happen, praise features they like, and ask questions they might never raise with a branch or call centre.

I reviewed a sample of 60 posts about CommBank on X, posted between 15 April and 12 June 2026. The sample is simulated for training, so treat the findings below as examples of what the full data could show. 26 posts came from CommBank and 34 from others (28 customers, 2 business customers, 2 community organisations, a scam awareness group and a news outlet).

### Results

1. **Three topics dominate the conversation:** Digital banking (13 posts), fraud and scams (11) and financial wellbeing (9) make up 55% of all posts.

2. **Scam education drives the most engagement:** The five most engaged posts are all CommBank scam or security tips. The top post, a "safe account" scam warning, reached 210,000 views and 12,165 engagements. CommBank's fraud posts reached a 5.6% engagement rate, against 1.2% for outage notices. A news outlet and a scam awareness group also quoted CommBank's scam advice, which spread it further.

3. **Format matters:** Among CommBank's own posts, video reached a 5.1% engagement rate and images 4.5%, while text only posts reached 1.1%.

4. **Overall sentiment hides the customer view:** Across all 60 posts, 43% are positive and 18% negative. Looking only at the 34 posts from customers and other accounts, 38% are positive, 32% negative and 24% mixed.

5. **Pain points are clear:** Every branch and ATM post is negative. Outage posts average a negative sentiment score. Digital banking is the most discussed topic and the most divided, with 4 positive, 4 negative and 4 mixed posts.

6. **Mixed posts are hidden feature requests:** Customers asked for manual merchant renaming, a low balance warning before direct debits, adjustable font size, a clearer scam reporting button and greener lending options.

7. **Support needs come outside office hours:** 11 posts needed a reply from CommBank, about app access, stuck payments, ATMs and scam reports. 9 of those 11 arrived before 9am or after 5pm, mostly during morning and evening commutes.

8. **Customers spot outages first:** On 7 May, a customer asked "Is PayID down?" at 7:30am. CommBank acknowledged the delay at 8:02am. Clear communication earns credit too. A customer thanked CommBank for announcing scheduled maintenance in advance.


**Insights InsightSpark could offer**

1. **Theme tracking:** Show which topics customers raise most each week and how that changes.
2. **Customer sentiment index:** Measure sentiment from customer posts only, separate from brand posts, so positive brand content does not hide real problems.
3. **Content benchmarks:** Compare engagement by topic and format to guide marketing. The sample suggests scam education with video or images works best.
4. **Pain points and feature requests:** Group complaints and mixed posts into a list of problems and requested features for product teams.
5. **Customer service triage:** Flag posts that need a reply and show when they arrive, so support teams can staff morning and evening peaks.
6. **Early outage alerts:** A spike in posts about failed payments or app errors can warn of an outage before internal systems or official notices catch it.
7. **Wider market signals:** Aggregated across many posts, scam reports and digital banking frustrations could give businesses, regulators and consumer groups an early view of emerging scam types and service problems in Australia.

**Risks and limits**

1. **Privacy:** Public posts can still identify people. InsightSpark should remove usernames, replace author IDs with random tokens, store follower counts as buckets, and report results in aggregate (the same techniques used in Task 2). It must also follow X's developer terms and Australian privacy law.
2. **Bias:** People on X do not represent every CommBank customer, and unhappy customers post more often than satisfied ones.
3. **Sentiment accuracy:** Automated models struggle with sarcasm. One customer wrote that their rent was labelled as entertainment, "which is... optimistic". A simple model could read that as positive. Regular human checks of a sample of labels would keep scores reliable.
4. **Sample size:** 60 simulated posts can suggest patterns but cannot prove them. Day of week and monthly trends need a much larger dataset.


Social media data shows what CommBank customers care about, what frustrates them and what they want next, often before other channels do. By collecting posts through the X API and adding topic, sentiment, intent and timing fields, InsightSpark can turn conversations into structured, anonymised data. That data supports marketing (scam education with visual content), customer service (out of hours support and early outage alerts) and product strategy (a ready list of feature requests), and adds a valuable real time customer view to InsightSpark's platform.
