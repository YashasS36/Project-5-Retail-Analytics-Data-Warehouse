import pandas as pd

customers = pd.read_csv("Data/Customers.csv")
products = pd.read_csv("Data/Products.csv")
orders = pd.read_csv("Data/Orders.csv")
order_items = pd.read_csv("Data/Order_Items.csv")

print("\n===== MISSING VALUES CHECK =====")
print("Customers:\n", customers.isnull().sum())
print("\nProducts:\n", products.isnull().sum())
print("\nOrders:\n", orders.isnull().sum())
print("\nOrder Items:\n", order_items.isnull().sum())

print("\n===== DUPLICATE RECORDS CHECK =====")
print("Customers:", customers.duplicated().sum())
print("Products:", products.duplicated().sum())
print("Orders:", orders.duplicated().sum())
print("Order Items:", order_items.duplicated().sum())

print("\n===== INVALID PRICE CHECK =====")
print(products[products["Price"] <= 0])

print("\n===== INVALID QUANTITY CHECK =====")
print(order_items[order_items["Quantity"] <= 0])

print("\nData Validation Completed Successfully!")