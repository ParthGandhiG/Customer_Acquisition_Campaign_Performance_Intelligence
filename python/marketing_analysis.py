import pandas as pd
from scipy.stats import chi2_contingency

customers = pd.read_csv("data/customers.csv")
campaigns = pd.read_csv("data/campaigns.csv")
daily = pd.read_csv("data/campaign_daily.csv")
orders = pd.read_csv("data/orders.csv")
experiment = pd.read_csv("data/experiment.csv")

# Channel performance
daily = daily.merge(campaigns[["campaign_id","channel"]], on="campaign_id")
channel = daily.groupby("channel").agg(
    spend=("spend","sum"),
    conversions=("conversions","sum"),
    revenue=("revenue","sum")
)
channel["cac"] = channel["spend"] / channel["conversions"]
channel["roas"] = channel["revenue"] / channel["spend"]
print("CHANNEL PERFORMANCE")
print(channel.round(2))

# Customer LTV
ltv = orders.groupby("customer_id")["revenue"].sum().rename("ltv").reset_index()
customer_value = customers.merge(ltv, on="customer_id", how="left").fillna({"ltv":0})
print("\nLTV BY ACQUISITION CHANNEL")
print(customer_value.groupby("acquisition_channel")["ltv"].agg(
    customers="count", avg_ltv="mean", median_ltv="median"
).round(2).sort_values("avg_ltv", ascending=False))

# A/B test
table = pd.crosstab(experiment["experiment_group"], experiment["converted"])
chi2, p_value, _, _ = chi2_contingency(table)
rates = experiment.groupby("experiment_group")["converted"].mean() * 100
print("\nA/B TEST")
print("Conversion rates (%):")
print(rates.round(2))
print("Chi-square p-value:", round(p_value, 5))
