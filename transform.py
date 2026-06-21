import pandas as pd

# Load data
customers = pd.read_csv("Data/Customers.csv")
products = pd.read_csv("Data/Products.csv")
orders = pd.read_csv("Data/Orders.csv")
order_items = pd.read_csv("Data/Order_Items.csv")

# Merge Orders with Customers
df = pd.merge(orders, customers, on="Customer_ID")

# Merge with Order Items
df = pd.merge(df, order_items, on="Order_ID")

# Merge with Products
df = pd.merge(df, products, on="Product_ID")

# Create Revenue Column
df["Revenue"] = df["Quantity"] * df["Price"]

# Save transformed data
df.to_csv("Output/Transformed_Retail.csv", index=False)

print("\nTransformation Completed Successfully!")
print("\nRows and Columns:")
print(df.shape)

print("\nColumns:")
print(df.columns.tolist())

print("\nFirst 5 Rows:")
print(df.head())