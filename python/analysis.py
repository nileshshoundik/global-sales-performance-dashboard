import pandas as pd

df = pd.read_csv("data/superstore_clean_final.csv")

print("Dataset Shape:", df.shape)

total_sales = df["Sales"].sum()
total_profit = df["Profit"].sum()
profit_margin = total_profit / total_sales

print("\n===== BASIC KPIs =====")
print("Total Sales:", round(total_sales, 2))
print("Total Profit:", round(total_profit, 2))
print("Overall Profit Margin:", round(profit_margin * 100, 2), "%")

yearly_sales = df.groupby("Year")["Sales"].sum()
print("\nSales by Year:\n", yearly_sales)

region_profit = df.groupby("Region")["Profit"].sum()
print("\nProfit by Region:\n", region_profit)

top_products = df.groupby("Product.Name")["Sales"].sum().sort_values(ascending=False).head(5)
print("\nTop 5 Products:\n", top_products)

print("\n successfully Completed!")