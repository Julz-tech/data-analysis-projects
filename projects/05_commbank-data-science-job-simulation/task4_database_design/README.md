# Task 4. Database Design for CommBank Twitter Data

## Background

Task 3 showed the value of unstructured social media data. To use it, the data needs structure. This task asks for a database that stores tweets from the CommBank account, user replies, quote retweets and direct mentions.

A good database avoids storing the same information twice. Duplicate data wastes space and can become inconsistent when one copy changes and another doesn't. [Microsoft's database design basics](https://support.microsoft.com/en-us/office/database-design-basics-eb2159cf-1e30-401a-8084-bd4f9c9ca1f5) say an effective database should

1. divide information into subject based tables to reduce duplicate data
2. give the database what it needs to join tables together
3. support the accuracy and integrity of the data
4. meet data processing and reporting needs

## Design process

I followed Microsoft's steps.

1. **Find the information to store:** Tweet text, posting time, author details, engagement counts, which tweet a reply or quote refers to, accounts mentioned, and hashtags.
2. **Divide it into subjects:** Accounts, tweets, mentions and hashtags are separate subjects, so each becomes its own table.
3. **Turn items into columns:** Each fact becomes a field in the table it describes.
4. **Choose primary keys:** Each table gets a unique ID column.
5. **Set up relationships:** Tables link through shared IDs, with one extra linking table where a many to many relationship exists.

## Diagram

```mermaid
erDiagram
    USERS ||--o{ TWEETS : posts
    TWEETS ||--o{ TWEETS : "is replied to or quoted by"
    TWEETS ||--o{ MENTIONS : contains
    USERS ||--o{ MENTIONS : "is mentioned in"
    TWEETS ||--o{ TWEET_HASHTAGS : uses
    HASHTAGS ||--o{ TWEET_HASHTAGS : "appears in"

    USERS {
        number user_id PK
        text username
        text display_name
        text account_type
        number follower_count
        boolean verified
        datetime account_created_at
    }
    TWEETS {
        number tweet_id PK
        number user_id FK
        text tweet_text
        datetime created_at
        text tweet_type
        number referenced_tweet_id FK
        number conversation_id
        text language
        number like_count
        number reply_count
        number retweet_count
        number quote_count
        number view_count
    }
    MENTIONS {
        number mention_id PK
        number tweet_id FK
        number mentioned_user_id FK
    }
    HASHTAGS {
        number hashtag_id PK
        text hashtag_text
    }
    TWEET_HASHTAGS {
        number tweet_id PK, FK
        number hashtag_id PK, FK
    }
```

## Tables

### 1. Users

One row for every account that posts or is mentioned, including CommBank.

| Field | Type | Description |
|---|---|---|
| **user_id** | Number | Unique ID for each account. **Primary key** |
| username | Text | The account handle, for example CommBank |
| display_name | Text | The name shown on the profile |
| account_type | Text | CommBank, Customer, Business, Media or Organisation |
| follower_count | Number | Followers when the data was collected |
| verified | Yes/No | Whether the account is verified |
| account_created_at | Date/Time | When the account was created |

### 2. Tweets

One row for every tweet. Original tweets, replies, quote retweets and mentions all live here, and `tweet_type` tells them apart.

| Field | Type | Description |
|---|---|---|
| **tweet_id** | Number | Unique ID for each tweet. **Primary key** |
| user_id | Number | The account that posted it. Links to Users |
| tweet_text | Text | The full text of the tweet |
| created_at | Date/Time | When the tweet was posted |
| tweet_type | Text | Original, Reply, Quote or Mention |
| referenced_tweet_id | Number | The tweet being replied to or quoted. Links back to Tweets. Blank for original tweets and standalone mentions |
| conversation_id | Number | ID of the first tweet in the thread, so a whole conversation can be grouped |
| language | Text | Language of the tweet, for example en |
| like_count | Number | Number of likes |
| reply_count | Number | Number of replies |
| retweet_count | Number | Number of retweets |
| quote_count | Number | Number of quote retweets |
| view_count | Number | Number of views |

### 3. Mentions

One row for each account mentioned in a tweet. One tweet can mention several accounts.

| Field | Type | Description |
|---|---|---|
| **mention_id** | Number | Unique ID for each mention. **Primary key** |
| tweet_id | Number | The tweet containing the mention. Links to Tweets |
| mentioned_user_id | Number | The account mentioned. Links to Users |

### 4. Hashtags

Each hashtag stored once.

| Field | Type | Description |
|---|---|---|
| **hashtag_id** | Number | Unique ID for each hashtag. **Primary key** |
| hashtag_text | Text | The hashtag, for example #ScamAwareness |

### 5. Tweet_Hashtags

Links tweets to hashtags. One tweet can use many hashtags, and one hashtag can appear in many tweets.

| Field | Type | Description |
|---|---|---|
| **tweet_id** | Number | Links to Tweets |
| **hashtag_id** | Number | Links to Hashtags |

**Primary key:** tweet_id and hashtag_id together, since each pair should appear only once.

## Relationships

| From | To | Type | How they link |
|---|---|---|---|
| Users | Tweets | One to many | One account posts many tweets. Each tweet has one author (`user_id`) |
| Tweets | Tweets | One to many | One tweet can have many replies and quote retweets (`referenced_tweet_id`) |
| Tweets | Mentions | One to many | One tweet can mention many accounts (`tweet_id`) |
| Users | Mentions | One to many | One account can be mentioned in many tweets (`mentioned_user_id`) |
| Tweets | Hashtags | Many to many | Connected through Tweet_Hashtags |

## How the design covers each type of data

| Data | Where it lives |
|---|---|
| CommBank tweets | Rows in Tweets where `user_id` is the CommBank account |
| User replies | Rows in Tweets where `tweet_type` is Reply. `referenced_tweet_id` points to the tweet they answer |
| Quote retweets | Rows in Tweets where `tweet_type` is Quote. `referenced_tweet_id` points to the quoted tweet |
| Direct mentions | Rows in Mentions where `mentioned_user_id` is CommBank's `user_id` |

## How it follows the guidelines

1. **Less duplicate data:** User details are stored once in Users instead of on every tweet. Each hashtag is stored once in Hashtags.
2. **Easy joins:** Every table connects through IDs. Joining Tweets and Users, for example, shows which account types reply to CommBank most.
3. **Accuracy and integrity:** Primary keys stop duplicate rows. Links between tables make sure every tweet belongs to a real user and every reply points to a real tweet.
4. **Supports reporting:** The design answers business questions directly, such as which CommBank tweets get the most replies, which hashtags appear most, and how many mentions CommBank receives each week.

**Possible extension:** A Tweet_Analysis table could store the topic, sentiment and intent labels proposed in Task 3, linked to Tweets by `tweet_id`.


