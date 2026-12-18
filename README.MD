# Telco Customer Churn Analysis (SQL)

## Question
Which customers are most likely to leave, and why?

## Data
Telco Customer Churn dataset from Kaggle: 7,043 customers, analysed in SQLite.

## Findings
- Overall churn rate: 26.5% (1,869 of 7,043 customers).
- Month-to-month contracts churn at 42.7%, compared with 2.8% for two-year contracts.
- Fiber optic customers churn at 41.9%, compared with 19.0% for DSL.
- Fiber customers without tech support churn at 49.4%, compared with 22.6% for those with it.
- Customers who left paid about 13 more per month on average than those who stayed.

## Recommendations
1. Offer tech support packages to fiber customers without it, and reward those who keep it.
2. Offer month-to-month customers a discount to move to a one-year or two-year contract.
3. Test each idea on a small group first and measure the results before rolling it out.

## Limitations
This analysis shows which factors go together with churn. It does not prove that one causes the other.

## Files
- `analysis.sql`: all the queries used