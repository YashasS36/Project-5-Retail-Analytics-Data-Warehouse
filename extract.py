import pandas as pd

customers = pd.read_csv("Data/Customers.csv")
products = pd.read_csv("Data/Products.csv")
orders = pd.read_csv("Data/Orders.csv")
order_items = pd.read_csv("Data/Order_Items.csv")

print("Customers Data Loaded:", customers.shape)
print("Products Data Loaded:", products.shape)
print("Orders Data Loaded:", orders.shape)
print("Order Items Data Loaded:", order_items.shape)