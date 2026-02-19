import pandas as pd

df = pd.read_csv("data/superstore nil.csv")

print("Initial Shape:", df.shape)


df = df.loc[:, ~df.columns.str.contains('^Unnamed')]

df["Order.Date"] = pd.to_datetime(df["Order.Date"], dayfirst=True, errors="coerce")
df["Ship.Date"] = pd.to_datetime(df["Ship.Date"], dayfirst=True, errors="coerce")

print("Order Date null after conversion:", df["Order.Date"].isnull().sum())
print("Ship Date null after conversion:", df["Ship.Date"].isnull().sum())

df["Sales"] = df["Sales"].astype(float)
df["Profit"] = df["Profit"].astype(float)
df["Quantity"] = df["Quantity"].astype(int)
df["Discount"] = df["Discount"].astype(float)

df = df.drop_duplicates()

df["Profit Margin"] = df["Profit"] / df["Sales"]

df["Year"] = df["Order.Date"].dt.year
df["Month"] = df["Order.Date"].dt.month
df["Month Name"] = df["Order.Date"].dt.month_name()
df["Quarter"] = df["Order.Date"].dt.quarter

print("Final Shape:", df.shape)
print("Missing Values:\n", df.isnull().sum())

df.to_csv("data/superstore_clean_final.csv", index=False)

print("Successfully clean file saved")