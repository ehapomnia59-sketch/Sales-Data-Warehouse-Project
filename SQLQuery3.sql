USE RetailDataWarehouse;
GO

-- 1. إجمالي المبيعات لكل شهر (تحليل زمني - Roll-up)
SELECT 
    d.Year,
    d.Month,
    SUM(f.Total_Sales_Amount) AS Monthly_Sales
FROM Fact_Sales f
JOIN Dim_Date d ON f.Date_Key = d.Date_Key
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;

-- 2. المبيعات في أيام الأسبوع مقابل عطلة نهاية الأسبوع (Slice & Dice)
SELECT 
    d.Is_Weekend,
    SUM(f.Total_Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Date d ON f.Date_Key = d.Date_Key
GROUP BY d.Is_Weekend;

-- 3. أكثر فئة منتجات مبيعاً (Top Category by Quantity)
SELECT 
    p.Category,
    SUM(f.Quantity_Sold) AS Total_Quantity
FROM Fact_Sales f
JOIN Dim_Product p ON f.Product_Key = p.Product_Key
GROUP BY p.Category
ORDER BY Total_Quantity DESC;

-- 4. الموظف صاحب أعلى مبيعات (Top Employee)
SELECT TOP 1
    e.Employee_Name,
    SUM(f.Total_Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Employee e ON f.Employee_Key = e.Employee_Key
GROUP BY e.Employee_Name
ORDER BY Total_Sales DESC;

-- 5. المبيعات حسب المنطقة للعملاء (Drill-down على المنطقة)
SELECT 
    c.Region,
    SUM(f.Total_Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Customer c ON f.Customer_Key = c.Customer_Key
GROUP BY c.Region
ORDER BY Total_Sales DESC;