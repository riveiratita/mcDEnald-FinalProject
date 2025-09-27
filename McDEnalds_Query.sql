--1
SELECT REPLACE(T.TransactionID, 'R', LEFT(C.CustomerName, 1)) AS TransactionID,
C.CustomerName,
SUM (TD.TransactionQuantity) AS TotalQuantity
FROM Transactions T
JOIN Customer C ON t.CustomerID = C.CustomerID
JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
WHERE CHARINDEX('a', C.CustomerName) > 0 AND C.CustomerGender = 'Female'
GROUP BY T.TransactionID, C.CustomerName;

--2
SELECT T.TransactionID, C.CustomerName, AVG(TD.TransactionQuantity) AS AverageQuantity
FROM Transactions T
JOIN Customer C ON T.CustomerID = C.CustomerID
JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
WHERE MONTH(T.TransactionDate) > 5 AND DAY(T.TransactionDate) > 14
GROUP BY T.TransactionID, C.CustomerName;

--3
SELECT PT.ProductTypeID, UPPER(PT.ProductTypeName) AS ProductTypeName, COUNT(DISTINCT T.TransactionID) AS TotalProductType, SUM(TD.TransactionQuantity) AS TotalQuantity
FROM ProductType PT
JOIN Product P ON PT.ProductTypeID = P.ProductTypeID
JOIN TransactionDetail TD ON P.ProductID = TD.ProductID
JOIN Transactions T ON TD.TransactionID = T.TransactionID
WHERE RIGHT(PT.ProductTypeID, 1) % 2 = 0 AND PT.ProductTypeName LIKE '%e%'
GROUP BY PT.ProductTypeID, PT.ProductTypeName;

--4
SELECT T.TransactionID, CONCAT('Mr. ', LOWER(C.CustomerName)) AS CustomerName, MIN(TD.TransactionQuantity) AS MinimumPurchase, MAX(TD.TransactionQuantity) AS MaximumPurchase
FROM Transactions T
JOIN Customer C ON T.CustomerID = C.CustomerID
JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
WHERE YEAR(T.TransactionDate) > 2019AND C.CustomerGender = 'Male'
GROUP BY T.TransactionID, C.CustomerName;

--5
SELECT T.TransactionID, 
FORMAT(T.TransactionDate, 'dd mmm yyyy') AS TransactionDate, 
S.StaffName, 
CONCAT(P.ProductID, '-', LEFT(P.ProductName, 1)) AS ProductID, 
P.ProductName
FROM (
        SELECT TransactionID, TransactionDate, StaffID
        FROM Transactions
        WHERE DAY(TransactionDate) < 16
    ) T
JOIN (
        SELECT ProductID, ProductName
        FROM Product
        WHERE ProductPrice > (
            SELECT AVG(ProductPrice)
            FROM Product
        )
    ) P ON T.TransactionID = P.ProductID
JOIN Staff S ON T.StaffID = S.StaffID;


--6
SELECT FORMAT(T.TransactionDate, 'dd mm yyyy') AS TransactionDate, LOWER(C.CustomerName) AS CustomerName,
    (
        SELECT SUM(P.ProductPrice * TD.TransactionQuantity)
        FROM TransactionDetail TD
        JOIN Product P ON TD.ProductID = P.ProductID
        WHERE TD.TransactionID = T.TransactionID
    ) AS TotalPrice
FROM (
        SELECT TransactionID, TransactionDate, CustomerID
        FROM Transactions
    ) T
JOIN (
        SELECT CustomerID, CustomerName
        FROM Customer
        WHERE LEN(CustomerName) > 7
            AND CustomerAddress LIKE '%i%'
    ) C ON T.CustomerID = C.CustomerID;


--7
SELECT REPLACE(T.TransactionID, 'R', UPPER(RIGHT(C.CustomerName, 1))) AS TransactionID, FORMAT(T.TransactionDate, 'dd, mmm, yyyy') AS TransactionDate, 
C.CustomerName, 
SUM(P.ProductPrice * TD.TransactionQuantity) AS TotalPrice
FROM 
    (
        SELECT TransactionID, TransactionDate, CustomerID, PaymentMethodID
        FROM Transactions
    ) T
JOIN 
    (
        SELECT CustomerID, CustomerName
        FROM Customer
    ) C ON T.CustomerID = C.CustomerID
JOIN 
    (
        SELECT TransactionID, ProductID, TransactionQuantity
        FROM TransactionDetail
    ) TD ON T.TransactionID = TD.TransactionID
JOIN 
    (
        SELECT ProductID, ProductPrice
        FROM Product
    ) P ON TD.ProductID = P.ProductID
WHERE T.TransactionID IN (
        SELECT T.TransactionID
        FROM Transactions T
        JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
        JOIN Product P ON TD.ProductID = P.ProductID
        GROUP BY T.TransactionID
        HAVING SUM(P.ProductPrice * TD.TransactionQuantity) <
        (
		SELECT AVG(TotalPrice)
        FROM (
             SELECT SUM(P.ProductPrice * TD.TransactionQuantity) AS TotalPrice
			 FROM Transactions T
             JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
             JOIN Product P ON TD.ProductID = P.ProductID
             GROUP BY T.TransactionID) AS AvgTotalPrice))
    AND EXISTS (
        SELECT 1
        FROM PaymentMethod PM
        WHERE PM.PaymentMethodID = T.PaymentMethodID
          AND LEN(PM.PaymentMethodName) >= 2
    ) GROUP BY T.TransactionID, T.TransactionDate, C.CustomerName;

-- 8
SELECT T.TransactionID, CONCAT('Mr/Ms ', C.CustomerName) AS CustomerName, C.CustomerPhoneNumber AS CustomerTelephoneNumber, S.StoreName AS StoreName
FROM (
        SELECT TransactionID, CustomerID, StoreID
        FROM Transactions
    ) T
JOIN (
        SELECT CustomerID, CustomerName, CustomerPhoneNumber
        FROM Customer
    ) C ON T.CustomerID = C.CustomerID
JOIN (
        SELECT StoreID, StoreName
        FROM Store
        WHERE RIGHT(StorePhoneNumber, 1) % 2 <> 0
    ) S ON T.StoreID = S.StoreID
WHERE (
        SELECT COUNT(*)
        FROM (
            SELECT DISTINCT TransactionID
            FROM TransactionDetail
            WHERE TransactionID = T.TransactionID
        ) AS UniqueTransactions
    ) > (
        SELECT AVG(Quantity)
        FROM (
            SELECT TransactionID, SUM(TransactionQuantity) AS Quantity
            FROM TransactionDetail
            GROUP BY TransactionID
        ) AS AvgQuantity);

--9
CREATE VIEW staff_activeness AS
SELECT T.TransactionID,YEAR(T.TransactionDate) AS YearOfTransactionDate, S.StaffName,SUM(TD.TransactionQuantity) AS TotalQuantity, AVG(TD.TransactionQuantity) AS AverageQuantity
FROM Transactions T
JOIN Staff S ON T.StaffID = S.StaffID
JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
WHERE S.StaffGender = 'Female' AND T.TransactionDate >= DATEADD(YEAR, -6, GETDATE())
GROUP BY T.TransactionID, YEAR(T.TransactionDate), S.StaffName;

--10
CREATE VIEW payment_method_usage AS
SELECT 
    PM.PaymentMethodID,
    PM.PaymentMethodName,
    MIN(TD.TransactionQuantity) AS MinimumQuantity,
    MAX(TD.TransactionQuantity) AS MaximumQuantity
FROM Transactions T
JOIN PaymentMethod PM ON T.PaymentMethodID = PM.PaymentMethodID
JOIN TransactionDetail TD ON T.TransactionID = TD.TransactionID
WHERE MONTH(T.TransactionDate) < 5AND LEN(PM.PaymentMethodName) < 5
GROUP BY PM.PaymentMethodID, PM.PaymentMethodName;

