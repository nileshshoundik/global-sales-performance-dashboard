CREATE DATABASE sales_project;
USE sales_project;

CREATE TABLE sales (
    Category VARCHAR(100),
    City VARCHAR(100),
    Country VARCHAR(100),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Discount DECIMAL(5,2),
    Market VARCHAR(100),
    Record_Count INT,
    Order_Date DATE,
    Order_ID VARCHAR(50),
    Order_Priority VARCHAR(50),
    Product_ID VARCHAR(50),
    Product_Name VARCHAR(255),
    Profit DECIMAL(15,2),
    Quantity INT,
    Region VARCHAR(100),
    Row_ID INT,
    Sales DECIMAL(15,2),
    Segment VARCHAR(50),
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Shipping_Cost DECIMAL(15,2),
    State VARCHAR(100),
    Sub_Category VARCHAR(100),
    Order_Year INT,
    Market2 VARCHAR(100),
    Profit_Margin DECIMAL(10,4),
    Order_Month INT,
    Month_Name VARCHAR(20),
    Order_Quarter INT
);
CREATE INDEX idx_order_date ON sales(Order_Date);
CREATE INDEX idx_region ON sales(Region);
CREATE INDEX idx_category ON sales(Category);
