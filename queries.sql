 Northwind SQL Analiz Tapşırıqları

 1. UK-də yerləşən müştərilər
SELECT CustomerID, CompanyName, ContactName, Country 
FROM Customers 
WHERE Country = 'UK' 
ORDER BY CompanyName ASC;

 2. Ən çox gəlir gətirən TOP 5 kateqoriya
SELECT 
    c.CategoryName,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount))::numeric, 2) AS TotalRevenue
FROM Categories c
JOIN Products p ON c.CategoryID = p.CategoryID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC
LIMIT 5;

 3. Hər işçinin cəmi satış məbləği
SELECT 
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount))::numeric, 2) AS TotalSales
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY TotalSales DESC;
