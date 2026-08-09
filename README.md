# Customer Acquisition & Campaign Performance Intelligence

A recruiter-ready marketing analytics portfolio project focused on **customer acquisition, campaign performance, attribution, LTV, CAC, ROAS, cohort analysis, and experimentation**.

> **All data is synthetic and created for portfolio purposes. No real customer or advertising data is included.**

## Business Problem

A growth marketing team needs to decide where to invest its acquisition budget.

The analysis answers:

1. Which channels and campaigns generate efficient growth?
2. Where are CAC and ROAS strongest or weakest?
3. Which channels attract higher-value customers?
4. How does customer value vary by country and device?
5. Which campaigns should be scaled, optimized, or challenged?
6. Did a new marketing experience improve conversion?

## Dataset

- **18,000 synthetic customers**
- Daily campaign performance across 8 campaigns
- **14,282 synthetic orders**
- **10,000 A/B test users**
- Acquisition channel
- Campaign
- Spend
- Impressions
- Clicks
- Conversions
- Revenue
- Customer LTV
- Country
- Device
- Experiment group

## Key Analytics

### Acquisition Performance
- CAC
- ROAS
- Spend efficiency
- Conversion rate
- CTR
- Campaign ranking

### Customer Value
- LTV by acquisition channel
- LTV by country and device
- Acquisition cohorts
- High-value customer segments

### Experimentation
- Control vs treatment conversion
- Conversion lift
- Revenue per user
- Statistical significance
- Business recommendation

### Budget Optimization
The project moves from reporting to decision-making by evaluating:
- Where to scale spend
- Where to reduce inefficient spend
- Where LTV justifies higher acquisition cost
- Where further experimentation is needed

## KPI Definitions

| KPI | Definition |
|---|---|
| CAC | Marketing spend / acquired customers |
| ROAS | Revenue / marketing spend |
| CTR | Clicks / impressions |
| CVR | Conversions / clicks |
| LTV | Customer revenue / customers |
| Revenue per User | Revenue / users |

## Recommended Dashboard

Build in **Power BI or Tableau** using `dashboard/dashboard_blueprint.md`.

1. Marketing Executive Overview
2. Campaign Performance
3. Customer Acquisition & LTV
4. Experimentation
5. Budget Allocation

## Repository Structure

```text
Customer_Acquisition_Campaign_Performance_Intelligence/
├── data/
│   ├── customers.csv
│   ├── campaigns.csv
│   ├── campaign_daily.csv
│   ├── orders.csv
│   ├── attribution.csv
│   └── experiment.csv
├── sql/
│   └── marketing_analysis.sql
├── python/
│   └── marketing_analysis.py
├── dashboard/
│   └── dashboard_blueprint.md
├── README.md
├── requirements.txt
└── .gitignore
```

## Skills Demonstrated

**SQL | Python | Marketing Analytics | Customer Acquisition | Campaign Analytics | CAC | ROAS | LTV | Cohort Analysis | A/B Testing | Statistical Analysis | KPI Reporting | Dashboarding | Business Recommendations**

## Recruiter Story

This project follows a real marketing analytics workflow:

**Marketing Spend → Campaign Performance → Customer Acquisition → LTV → Experimentation → Budget Recommendation**

The goal is to demonstrate that the analyst can answer not only **"what happened?"**, but also:

> **"Where should we invest next, why, and what is the expected business impact?"**
