CREATE DATABASE McDEnalds;
GO

USE mcDEnaldsDB;
GO

-- Staff Table
CREATE TABLE Staff (
    StaffID CHAR(5) PRIMARY KEY CHECK (StaffID LIKE 'ST[0-9][0-9][0-9]'),
    StaffName VARCHAR(100) NOT NULL,
    StaffGender VARCHAR(6) NOT NULL CHECK (StaffGender IN ('Male', 'Female'))
);

-- Customer Table
CREATE TABLE Customer (
    CustomerID CHAR(5) PRIMARY KEY CHECK (CustomerID LIKE 'CU[0-9][0-9][0-9]'),
    CustomerName VARCHAR(100) NOT NULL,
    CustomerGender VARCHAR(6) NOT NULL CHECK (CustomerGender IN ('Male', 'Female')),
    CustomerAddress VARCHAR(255) NOT NULL CHECK (CustomerAddress LIKE '%Street'),
    CustomerPhoneNumber VARCHAR(15) NOT NULL CHECK (CustomerPhoneNumber LIKE '(+62)%')
);

-- Store Table
CREATE TABLE Store (
    StoreID CHAR(5) PRIMARY KEY CHECK (StoreID LIKE 'SO[0-9][0-9][0-9]'),
    StoreName VARCHAR(100) NOT NULL,
    StoreAddress VARCHAR(255) NOT NULL CHECK (StoreAddress LIKE '%Street'),
    StorePhoneNumber VARCHAR(15) NOT NULL CHECK (StorePhoneNumber LIKE '(021)%')
);

-- PaymentMethod Table
CREATE TABLE PaymentMethod (
    PaymentMethodID CHAR(5) PRIMARY KEY CHECK (PaymentMethodID LIKE 'PM[0-9][0-9][0-9]'),
    PaymentMethodName VARCHAR(50) NOT NULL
);

-- ProductType Table
CREATE TABLE ProductType (
    ProductTypeID CHAR(5) PRIMARY KEY CHECK (ProductTypeID LIKE 'PT[0-9][0-9][0-9]'),
    ProductTypeName VARCHAR(50) NOT NULL
);

-- Product Table
CREATE TABLE Product (
    ProductID CHAR(5) PRIMARY KEY CHECK (ProductID LIKE 'PR[0-9][0-9][0-9]'),
    ProductName VARCHAR(100) NOT NULL CHECK (LEN(ProductName) >= 5),
    ProductTypeID CHAR(5) NOT NULL,
    ProductPrice DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (ProductTypeID) REFERENCES ProductType(ProductTypeID)
);

-- Transactions Table
CREATE TABLE Transactions (
    TransactionID CHAR(5) PRIMARY KEY CHECK (TransactionID LIKE 'TR[0-9][0-9][0-9]'),
    TransactionDate DATETIME NOT NULL CHECK (TransactionDate <= GETDATE()),
    StaffID CHAR(5) NOT NULL,
    CustomerID CHAR(5) NOT NULL,
    StoreID CHAR(5) NOT NULL,
    PaymentMethodID CHAR(5) NOT NULL,
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (StoreID) REFERENCES Store(StoreID),
    FOREIGN KEY (PaymentMethodID) REFERENCES PaymentMethod(PaymentMethodID)
);

-- TransactionDetail Table
CREATE TABLE TransactionDetail (
    TransactionID CHAR(5) NOT NULL,
    ProductID CHAR(5) NOT NULL,
    TransactionQuantity INT NOT NULL CHECK (TransactionQuantity BETWEEN 1 AND 200),
    PRIMARY KEY (TransactionID, ProductID),
    FOREIGN KEY (TransactionID) REFERENCES Transactions(TransactionID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);
