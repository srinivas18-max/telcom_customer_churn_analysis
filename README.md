# Telco Customer Churn Analysis

An end-to-end analysis of why telecom customers leave and who is most at risk, using Python, SQL (SQLite) and machine learning.

## Project overview

A telecom company lost 26.58% of its customers. This project finds out which customers churn, what drives it, and what the company can do about it. It covers data cleaning, SQL analysis, visual exploration, feature engineering, predictive modeling and business recommendations.

**Tools:** Python, pandas, NumPy, SQL (SQLite), matplotlib, seaborn, scikit-learn

**Dataset:** IBM Telco Customer Churn sample data: 7,043 customers and 21 columns (7,032 rows after cleaning). Source: [Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

## Key findings

- **1,869 of 7,032 customers churned (26.58%)**, taking about 30.5% of monthly revenue with them.
- **Contract type is the biggest driver:** month-to-month customers churn at 42.71% vs 2.85% for two-year contracts, and make up about 89% of all churn.
- **The first year is the danger zone:** churn is 47.68% in months 0 to 12 and 9.51% after 49+ months.
- **Highest-risk segment:** new, month-to-month, fiber optic customers: 916 customers (13% of the base) with a 70.2% churn rate, about 34% of all churn.
- **Support services and payment method matter:** customers with neither tech support nor online security churn at 48.96% vs 9.03% with both. Electronic check users churn at 45.29%, about 3x the rate of automatic payers.

![Churn by contract](images/02_churn_by_contract.png)
![Churn by tenure group](images/04_churn_by_tenure_group.png)
![Churn by internet service and payment method](images/06_churn_internet_payment.png)

## Methodology

1. **Data cleaning:** converted `TotalCharges` from text to numeric and removed 11 rows with blank values (all new customers with tenure 0). Standardized labels such as "No internet service" and "No phone service".
2. **SQL analysis:** loaded the cleaned data into SQLite and wrote 8 queries covering churn rate by contract, tenure, internet service, payment method and support services, revenue impact, and the high-risk segment (see `sql/churn_queries.sql`).
3. **Visual exploration:** 8 charts covering the churn split, drivers, tenure, charges and correlations.
4. **Feature engineering:** created `NumServices`, `HasSupport`, `AutoPay` and `AvgChargePerMonth`; encoded categorical variables; made a stratified 80/20 train-test split; scaled numeric features using statistics from the training set only, to avoid data leakage.
5. **Modeling:** compared Logistic Regression and Random Forest, using class weights to handle the 73/27 class imbalance.
6. **Business recommendations:** turned the findings into actions, with an illustrative estimate of the revenue at stake.

## Model results

| Metric | Logistic Regression | Random Forest |
|---|---|---|
| Accuracy | 0.729 | 0.746 |
| Precision | 0.493 | 0.514 |
| Recall | 0.789 | 0.802 |
| F1 | 0.607 | 0.626 |
| ROC-AUC | 0.835 | 0.838 |

**Chosen model: Random Forest.** It scored slightly higher on every metric and catches about 80% of churners (300 of 374 in the test set). Accuracy was deliberately traded for recall, since predicting "stayed" for everyone would already score 73.4%.

Ranking customers by predicted risk, the riskiest 20% contain **48.4% of all churners** (about 2.4x better than random targeting). Actual churn by risk tier: Low 6.8%, Medium 34.4%, High 64.2%.

![Confusion matrices](images/09_confusion_matrices.png)
![ROC curve](images/10_roc_curve.png)
![Feature importance](images/11_feature_importance.png)

## Recommendations

1. Offer discounted 1- or 2-year contracts to month-to-month customers, starting with new ones.
2. Build a stronger onboarding program for the first 12 months.
3. Offer a free trial of tech support and online security to at-risk internet customers.
4. Encourage a move from electronic check to automatic payment with a small bill credit.
5. Review fiber optic pricing and service quality.
6. Use the model's High-risk tier to decide who the retention team contacts first.

**Illustrative impact:** if an offer keeps 20% of would-be churners in the high-risk segment (about 129 of 643 customers, with an average monthly bill of 82.70), roughly 127,600 in annual revenue is retained, before the cost of the offer.

## Limitations

- Findings show association, not proven cause.
- Contract, tenure and charges overlap, so their effects can't be fully separated.
- Precision is about 0.5, so around half of flagged customers would not have left.
- The data is one snapshot of one company, with no cost, offer or behavior data.
- The recommended offers are untested, so an A/B test is the right next step.

## Next steps

- Run an A/B test of the contract offer on the high-risk tier
- Tune the model and try gradient boosting (XGBoost / LightGBM)
- Adjust the decision threshold to balance recall and precision
- Add behavioral data such as support calls and usage trends

## Project structure

```
├── data/
│   ├── raw/            original dataset (not modified)
│   └── processed/      cleaned and model-ready data
├── notebooks/
│   └── 01_churn_analysis.ipynb
├── sql/
│   └── churn_queries.sql
├── images/             charts used in this README
├── requirements.txt
└── README.md
```

## How to run

1. Clone the repository and open the folder.
2. Install dependencies: `python -m pip install -r requirements.txt`
3. Get the dataset from the Kaggle link above and save it as `data/raw/Telco-Customer-Churn.xlsx`. Kaggle provides a CSV, so either save it as an Excel file with that name, or change the `pd.read_excel(...)` line in the notebook to `pd.read_csv(...)` with your CSV filename.
4. Open `notebooks/01_churn_analysis.ipynb` and choose **Run All**. The notebook creates the cleaned data files and the SQLite database as it runs.

## Author

**P. Srinivas**: [LinkedIn](https://www.linkedin.com/in/p-srinivas18)
