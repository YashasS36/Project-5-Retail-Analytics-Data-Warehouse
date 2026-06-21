CREATE TABLE Dim_Customers (
    Customer_Key INT PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE Dim_Products (
    Product_Key INT PRIMARY KEY,
    Product_ID VARCHAR(10),
    Product_Name VARCHAR(100),
    Category VARCHAR(50)
);

CREATE TABLE Dim_Time (
    Time_Key INT PRIMARY KEY,
    Date DATE,
    Month INT,
    Quarter INT,
    Year INT
);

CREATE TABLE Fact_Sales (
    Sales_Key INT PRIMARY KEY,
    Customer_Key INT,
    Product_Key INT,
    Time_Key INT,
    Quantity INT,
    Revenue NUMERIC(12,2),

    FOREIGN KEY (Customer_Key)
        REFERENCES Dim_Customers(Customer_Key),

    FOREIGN KEY (Product_Key)
        REFERENCES Dim_Products(Product_Key),

    FOREIGN KEY (Time_Key)
        REFERENCES Dim_Time(Time_Key)
);