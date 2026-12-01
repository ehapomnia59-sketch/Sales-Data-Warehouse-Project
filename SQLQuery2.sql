CREATE DATABASE RetailDataWarehouse;
GO
USE RetailDataWarehouse;
GO

CREATE TABLE Dim_Date (
    Date_Key INT PRIMARY KEY,
    Full_Date DATE,
    Day_of_Week VARCHAR(20),
    Month INT,
    Quarter INT,
    Year INT,
    Is_Weekend VARCHAR(5)
);

CREATE TABLE Dim_Product (
    Product_Key INT IDENTITY(1,1) PRIMARY KEY,
    Product_ID VARCHAR(10),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Brand VARCHAR(50)
);

CREATE TABLE Dim_Customer (
    Customer_Key INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Region VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Dim_Branch (
    Branch_Key INT IDENTITY(1,1) PRIMARY KEY,
    Branch_ID VARCHAR(10),
    Branch_Name VARCHAR(100),
    Region VARCHAR(50),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Dim_Employee (
    Employee_Key INT IDENTITY(1,1) PRIMARY KEY,
    Employee_ID VARCHAR(10),
    Employee_Name VARCHAR(100),
    Job_Title VARCHAR(50),
    Department VARCHAR(50)
);

CREATE TABLE Fact_Sales (
    Transaction_ID VARCHAR(10) PRIMARY KEY,
    Date_Key INT,
    Product_Key INT,
    Customer_Key INT,
    Branch_Key INT,
    Employee_Key INT,
    Quantity_Sold INT,
    Unit_Price DECIMAL(10,2),
    Total_Sales_Amount DECIMAL(10,2),
    Discount_Amount DECIMAL(10,2),
    FOREIGN KEY (Date_Key) REFERENCES Dim_Date(Date_Key),
    FOREIGN KEY (Product_Key) REFERENCES Dim_Product(Product_Key),
    FOREIGN KEY (Customer_Key) REFERENCES Dim_Customer(Customer_Key),
    FOREIGN KEY (Branch_Key) REFERENCES Dim_Branch(Branch_Key),
    FOREIGN KEY (Employee_Key) REFERENCES Dim_Employee(Employee_Key)
);
GO

INSERT INTO Dim_Product (Product_ID, Product_Name, Category, SubCategory, Brand) VALUES
('P001','Wireless Mouse','Electronics','Accessories','Logitech'), ('P002','Bluetooth Headphones','Electronics','Audio','Sony'),
('P003','Cotton T-Shirt','Clothing','Tops','Nike'), ('P004','Denim Jeans','Clothing','Bottoms','Levis'),
('P005','Coffee Maker','Home Appliances','Kitchen','Philips'), ('P006','Blender','Home Appliances','Kitchen','Philips'),
('P007','Running Shoes','Clothing','Footwear','Adidas'), ('P008','Smart Watch','Electronics','Wearables','Apple'),
('P009','Desk Lamp','Home Appliances','Lighting','IKEA'), ('P010','Backpack','Clothing','Accessories','North Face');

INSERT INTO Dim_Customer (Customer_ID, Customer_Name, Gender, Region, City) VALUES
('C001','Ahmed Ali','Male','Cairo','Nasr City'), ('C002','Sara Hassan','Female','Giza','Dokki'),
('C003','Omar Khaled','Male','Alexandria','Sidi Gaber'), ('C004','Mona Youssef','Female','Cairo','Maadi'),
('C005','Youssef Adel','Male','Giza','Haram'), ('C006','Nourhan Samir','Female','Alexandria','Smouha'),
('C007','Karim Fathy','Male','Cairo','Heliopolis'), ('C008','Laila Mahmoud','Female','Giza','Mohandessin'),
('C009','Hassan Tarek','Male','Alexandria','Miami'), ('C010','Dina Ehab','Female','Cairo','Zamalek');

INSERT INTO Dim_Branch (Branch_ID, Branch_Name, Region, City, Country) VALUES
('B001','Cairo Main Branch','Cairo','Cairo','Egypt'), ('B002','Giza Branch','Giza','Giza','Egypt'),
('B003','Alexandria Branch','Alexandria','Alexandria','Egypt'), ('B004','Nasr City Branch','Cairo','Cairo','Egypt'),
('B005','Dokki Branch','Giza','Giza','Egypt');

INSERT INTO Dim_Employee (Employee_ID, Employee_Name, Job_Title, Department) VALUES
('E001','Mohamed Ibrahim','Sales Manager','Sales'), ('E002','Amira Saeed','Sales Representative','Sales'),
('E003','Tarek Nabil','Sales Representative','Sales'), ('E004','Hana Mostafa','Cashier','Operations'),
('E005','Adel Gamal','Sales Representative','Sales'), ('E006','Rania Fawzy','Cashier','Operations');

DECLARE @StartDate DATE = '2023-01-01';
DECLARE @EndDate DATE = '2023-12-31';
WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO Dim_Date (Date_Key, Full_Date, Day_of_Week, Month, Quarter, Year, Is_Weekend)
    VALUES (
        CAST(CONVERT(VARCHAR(8), @StartDate, 112) AS INT),
        @StartDate,
        DATENAME(WEEKDAY, @StartDate),
        MONTH(@StartDate),
        DATEPART(QUARTER, @StartDate),
        YEAR(@StartDate),
        CASE WHEN DATENAME(WEEKDAY, @StartDate) IN ('Friday', 'Saturday') THEN 'Yes' ELSE 'No' END
    );
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;

INSERT INTO Fact_Sales (Transaction_ID, Date_Key, Product_Key, Customer_Key, Branch_Key, Employee_Key, Quantity_Sold, Unit_Price, Total_Sales_Amount, Discount_Amount) VALUES
('T001', 20230105, 1, 1, 1, 1, 2, 150.00, 300.00, 10.00), ('T002', 20230107, 2, 2, 2, 2, 1, 800.00, 800.00, 0.00),
('T003', 20230210, 3, 3, 3, 3, 3, 120.00, 360.00, 5.00), ('T004', 20230215, 1, 1, 1, 1, 2, 150.00, 300.00, 10.00),
('T005', 20230320, 4, 4, 4, 4, 1, 450.00, 450.00, 20.00), ('T006', 20230325, 5, 5, 5, 5, 1, 1200.00, 1200.00, 0.00),
('T007', 20230401, 6, 6, 3, 6, 2, 600.00, 1200.00, 15.00), ('T008', 20230405, 7, 7, 1, 1, 1, 950.00, 950.00, 50.00),
('T009', 20230512, 8, 8, 2, 2, 1, 2500.00, 2500.00, 100.00),('T010', 20230518, 9, 9, 3, 3, 2, 300.00, 600.00, 0.00),
('T011', 20230622, 10, 10, 4, 4, 1, 400.00, 400.00, 20.00),('T012', 20230630, 3, 1, 1, 1, 1, 120.00, 120.00, 5.00),
('T013', 20230704, 2, 2, 2, 2, 1, 800.00, 800.00, 0.00), ('T014', 20230715, 1, 3, 3, 3, 2, 150.00, 300.00, 10.00),
('T015', 20230820, 4, 4, 4, 4, 1, 450.00, 450.00, 20.00), ('T016', 20230825, 5, 5, 5, 5, 1, 1200.00, 1200.00, 0.00),
('T017', 20230910, 6, 6, 3, 6, 2, 600.00, 1200.00, 15.00), ('T018', 20230915, 7, 7, 1, 1, 1, 950.00, 950.00, 50.00),
('T019', 20231001, 8, 8, 2, 2, 1, 2500.00, 2500.00, 100.00),('T020', 20231005, 9, 9, 3, 3, 2, 300.00, 600.00, 0.00),
('T021', 20231012, 10, 10, 4, 4, 1, 400.00, 400.00, 20.00),('T022', 20231118, 3, 1, 1, 1, 3, 120.00, 360.00, 5.00),
('T023', 20231122, 2, 2, 2, 2, 1, 800.00, 800.00, 0.00), ('T024', 20231201, 1, 3, 3, 3, 2, 150.00, 300.00, 10.00),
('T025', 20231210, 4, 4, 4, 4, 1, 450.00, 450.00, 20.00), ('T026', 20231215, 5, 5, 5, 5, 1, 1200.00, 1200.00, 0.00),
('T027', 20231220, 6, 6, 3, 6, 2, 600.00, 1200.00, 15.00), ('T028', 20231225, 7, 7, 1, 1, 1, 950.00, 950.00, 50.00),
('T029', 20231228, 8, 8, 2, 2, 1, 2500.00, 2500.00, 100.00),('T030', 20231230, 9, 9, 3, 3, 2, 300.00, 600.00, 0.00);
GO

SELECT 
    b.Branch_Name,
    SUM(f.Total_Sales_Amount) AS Total_Revenue
FROM Fact_Sales f
JOIN Dim_Branch b ON f.Branch_Key = b.Branch_Key
GROUP BY b.Branch_Name
ORDER BY Total_Revenue DESC;