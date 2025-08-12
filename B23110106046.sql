CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(100) NOT NULL,
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(10,2),
    Color VARCHAR(30),
    InventoryCount INT
);

CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    CarID INT REFERENCES Cars(CarID),
    SaleDate DATE,
    SalePrice NUMERIC(10,2),
    SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT REFERENCES Cars(CarID),
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(10,2),
    TechnicianID INT
);


INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('Ali Khan', 'Lahore', 'Punjab', '2023-01-15'),
('Sara Malik', 'Karachi', 'Sindh', '2023-03-10'),
('Ahmed Raza', 'Islamabad', 'ICT', '2023-05-20'),
('Usman Tariq', 'Faisalabad', 'Punjab', '2023-06-11'),
('Fatima Noor', 'Multan', 'Punjab', '2023-07-05'),
('Bilal Ahmed', 'Quetta', 'Balochistan', '2023-07-22'),
('Nadia Iqbal', 'Peshawar', 'KPK', '2023-08-01'),
('Hassan Ali', 'Sialkot', 'Punjab', '2023-08-19'),
('Maryam Javed', 'Hyderabad', 'Sindh', '2023-09-10'),
('Omer Farooq', 'Rawalpindi', 'Punjab', '2023-09-25');


INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES

('Corolla', 'Toyota', 2023, 30000.00, 'Black', 4),
('Camry', 'Toyota', 2023, 40000.00, 'White', 3),
('Yaris', 'Toyota', 2022, 25000.00, 'Red', 5),
('Hilux', 'Toyota', 2023, 45000.00, 'Blue', 2),
('Land Cruiser', 'Toyota', 2023, 90000.00, 'Black', 1),
('Fortuner', 'Toyota', 2023, 65000.00, 'White', 2),
('Civic', 'Honda', 2022, 35000.00, 'White', 5),
('Accord', 'Honda', 2023, 50000.00, 'Black', 2),
('City', 'Honda', 2022, 27000.00, 'Silver', 6),
('HR-V', 'Honda', 2023, 38000.00, 'Red', 3),
('Model S', 'Tesla', 2023, 80000.00, 'Red', 2),
('Model 3', 'Tesla', 2023, 55000.00, 'White', 3),
('Model X', 'Tesla', 2023, 95000.00, 'Black', 1),
('Alto', 'Suzuki', 2023, 15000.00, 'White', 8),
('Wagon R', 'Suzuki', 2023, 16000.00, 'Silver', 7),
('Cultus', 'Suzuki', 2023, 17000.00, 'Red', 5),
('Swift', 'Suzuki', 2023, 20000.00, 'Blue', 4),
('Bolan', 'Suzuki', 2023, 14000.00, 'White', 6),
('Mehran', 'Suzuki', 2022, 12000.00, 'Grey', 3);


INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Imran Khan', 'Sales', '2021-02-10'),
('Fatima Noor', 'Sales', '2022-05-05'),
('Zain Ali', 'Sales', '2020-08-15');


INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES

(1, 1, '2023-06-05', 29500.00, 1),
(2, 1, '2023-06-07', 29500.00, 1),
(3, 1, '2023-06-09', 29500.00, 1),
(4, 1, '2023-06-11', 29500.00, 1),
(5, 1, '2023-06-13', 29500.00, 1),
(6, 1, '2023-06-15', 29500.00, 1),
(7, 1, '2023-06-17', 29500.00, 1),
(8, 1, '2023-06-19', 29500.00, 1),
(9, 1, '2023-06-21', 29500.00, 1),
(10, 1, '2023-06-23', 29500.00, 1),
(1, 1, '2023-06-25', 29500.00, 1),
(2, 1, '2023-06-27', 29500.00, 1),
(3, 1, '2023-06-28', 29500.00, 1),
(4, 1, '2023-06-29', 29500.00, 1),
(5, 1, '2023-06-30', 29500.00, 1),
(6, 5, '2023-07-05', 89000.00, 2),
(7, 12, '2023-07-10', 94000.00, 2),
(8, 11, '2023-07-15', 79000.00, 2),
(9, 6, '2023-08-01', 64000.00, 3),
(10, 7, '2023-08-05', 34000.00, 3),
(1, 8, '2023-08-10', 49000.00, 3),
(2, 9, '2023-08-15', 26500.00, 3),
(3, 10, '2023-08-20', 37000.00, 3);

INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2023-09-01', 'Oil Change', 150.00, 101),
(2, '2023-09-10', 'Tire Rotation', 100.00, 102),
(3, '2023-09-20', 'Battery Check', 200.00, 103),
(4, '2023-09-25', 'Engine Repair', 1200.00, 104),
(5, '2023-09-30', 'Engine Repair', 800.00, 104),
(6, '2023-10-02', 'Transmission Repair', 1500.00, 105),
(7, '2023-10-05', 'Transmission Repair', 1800.00, 105),
(8, '2023-10-10', 'Paint Job', 700.00, 106),
(9, '2023-10-12', 'Paint Job', 900.00, 106);


-- 1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 2. Average sale price of all car sales
SELECT AVG(SalePrice) AS average_sale_price
FROM Sales;

-- 3. Most expensive car ever sold (with details)
SELECT c.Model, c.Brand, s.SalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
ORDER BY s.SalePrice DESC
LIMIT 1;

-- 4. Total inventory count
SELECT SUM(InventoryCount) AS total_inventory
FROM Cars;

-- 5. Earliest and most recent sale dates
SELECT MIN(SaleDate) AS earliest_sale,
       MAX(SaleDate) AS latest_sale
FROM Sales;


-- PART 2: GROUP BY Exercises


-- 1. Group cars by brand and count models
SELECT Brand, COUNT(Model) AS model_count
FROM Cars
GROUP BY Brand;

-- 2. Total sales amount per salesperson
SELECT sp.Name AS salesperson_name,
       SUM(s.SalePrice) AS total_sales_amount
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name;

-- 3. Average sale price for each car model
SELECT c.Model, AVG(s.SalePrice) AS average_price
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

-- 4. Average service cost per service type
SELECT ServiceType, AVG(Cost) AS average_cost
FROM ServiceRecords
GROUP BY ServiceType;

-- 5. Count of cars by brand and color
SELECT Brand, Color, COUNT(*) AS car_count
FROM Cars
GROUP BY Brand, Color;


-- PART 3: HAVING Clause Exercises


-- 1. Brands with more than 5 models
SELECT Brand, COUNT(DISTINCT Model) AS model_count
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

-- 2. Car models sold more than 10 times
SELECT c.Model, COUNT(s.SaleID) AS total_sales
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(s.SaleID) > 10;

-- 3. Salespersons with average sale price > 50000
SELECT sp.Name, AVG(s.SalePrice) AS avg_sale_price
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name
HAVING AVG(s.SalePrice) > 50000;

-- 4. Months with more than 20 sales
SELECT DATE_TRUNC('month', SaleDate) AS sale_month,
       COUNT(SaleID) AS total_sales
FROM Sales
GROUP BY DATE_TRUNC('month', SaleDate)
HAVING COUNT(SaleID) > 20;

-- 5. Service types with average cost > 500
SELECT ServiceType, AVG(Cost) AS avg_cost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;
