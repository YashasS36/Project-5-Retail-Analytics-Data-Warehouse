import pandas as pd

# Load transformed data
df = pd.read_csv("Output/Transformed_Retail.csv")

# -----------------------------
# Dim_Customers
# -----------------------------
dim_customers = df[
    ["Customer_ID", "Customer_Name", "City", "Region"]
].drop_duplicates()

dim_customers.insert(
    0,
    "Customer_Key",
    range(1, len(dim_customers) + 1)
)

# -----------------------------
# Dim_Products
# -----------------------------
dim_products = df[
    ["Product_ID", "Product_Name", "Category"]
].drop_duplicates()

dim_products.insert(
    0,
    "Product_Key",
    range(1, len(dim_products) + 1)
)

# -----------------------------
# Dim_Time
# -----------------------------
dim_time = pd.DataFrame()

dim_time["Date"] = pd.to_datetime(df["Order_Date"]).drop_duplicates()

dim_time = dim_time.sort_values("Date")

dim_time["Time_Key"] = range(1, len(dim_time) + 1)

dim_time["Month"] = dim_time["Date"].dt.month
dim_time["Quarter"] = dim_time["Date"].dt.quarter
dim_time["Year"] = dim_time["Date"].dt.year

dim_time = dim_time[
    ["Time_Key", "Date", "Month", "Quarter", "Year"]
]

# -----------------------------
# Fact_Sales
# -----------------------------

fact_sales = df.merge(
    dim_customers[["Customer_ID", "Customer_Key"]],
    on="Customer_ID"
)

fact_sales = fact_sales.merge(
    dim_products[["Product_ID", "Product_Key"]],
    on="Product_ID"
)

fact_sales = fact_sales.merge(
    dim_time[["Date", "Time_Key"]],
    left_on=pd.to_datetime(fact_sales["Order_Date"]),
    right_on="Date"
)

fact_sales = fact_sales[
    [
        "Customer_Key",
        "Product_Key",
        "Time_Key",
        "Quantity",
        "Revenue"
    ]
]

fact_sales.insert(
    0,
    "Sales_Key",
    range(1, len(fact_sales) + 1)
)

# -----------------------------
# Save Files
# -----------------------------

dim_customers.to_csv(
    "Output/Dim_Customers.csv",
    index=False
)

dim_products.to_csv(
    "Output/Dim_Products.csv",
    index=False
)

dim_time.to_csv(
    "Output/Dim_Time.csv",
    index=False
)

fact_sales.to_csv(
    "Output/Fact_Sales.csv",
    index=False
)

print("Star Schema Created Successfully!")

print("\nDim_Customers:", dim_customers.shape)
print("Dim_Products:", dim_products.shape)
print("Dim_Time:", dim_time.shape)
print("Fact_Sales:", fact_sales.shape)