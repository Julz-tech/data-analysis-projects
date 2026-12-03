# Task 2. Gender Pay Equality Classification

## Background

After many internal complaints about gender pay inequality, Daikibo Industrials asked Deloitte to investigate. Deloitte's Forensic Tech team built an algorithm that gives each job role in each factory an **Equality Score**.

* The score is a whole number from -100 to +100.
* 0 means pay is equal between genders.
* The further from 0, the bigger the pay gap.

Task: to add a fourth column, **Equality class**, to the table.

| Class | Rule |
|---|---|
| Fair | Score from -10 to +10 |
| Unfair | Score below -10 or above +10 |
| Highly Discriminative | Score below -20 or above +20 |

## Method

In [`Equality_Table.xlsx`](Equality_Table.xlsx), column D uses this formula, filled down for all 37 rows.

```
=IF(ABS(C2)<=10,"Fair",IF(ABS(C2)<=20,"Unfair","Highly Discriminative"))
```

How it works.

1. `ABS(C2)` takes the size of the score and ignores the sign, since a gap in either direction counts. A score of -25 and a score of +25 are equally unfair.
2. The first `IF` checks whether the gap is 10 or less. If so, the role is **Fair**.
3. If not, the second `IF` checks whether the gap is 20 or less. If so, it is **Unfair**.
4. Anything larger is **Highly Discriminative**.



## Results

| Equality class | Job roles |
|---|---|
| Fair | 19 |
| Unfair | 11 |
| Highly Discriminative | 7 |
| **Total** | **37** |

## Conclusion

Almost half of the job roles (18 of 37) show an unfair or highly discriminative pay gap.
