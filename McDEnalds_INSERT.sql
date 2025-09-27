INSERT INTO ProductType (ProductTypeID, ProductTypeName) VALUES
('PT001', 'Breakfast'),
('PT002', 'Burger'),
('PT003', 'Chicken'),
('PT004', 'Dessert'),
('PT005', 'Meals'),
('PT006', 'Fish'),
('PT007', 'Coffee'),
('PT008', 'Family Package'),
('PT009', 'Sad Meal'),
('PT010', 'Drinks');

INSERT INTO PaymentMethod (PaymentMethodID, PaymentMethodName) VALUES
('PM001', 'Cash'),
('PM002', 'Debit Card'),
('PM003', 'Credit Card'),
('PM004', 'GePay'),
('PM005', 'SheppePay'),
('PM006', 'ERIS'),
('PM007', 'EVA'),
('PM008', 'DENA'),
('PM009', 'E.Saku'),
('PM010', 'Flep');

INSERT INTO Staff (StaffID, StaffName, StaffGender) VALUES
('ST001', 'Budi', 'Male'),
('ST002', 'Siti', 'Female'),
('ST003', 'Ahmad', 'Male'),
('ST004', 'Rina', 'Female'),
('ST005', 'Dedi', 'Male'),
('ST006', 'Maya', 'Female'),
('ST007', 'Agus', 'Male'),
('ST008', 'Nina', 'Female'),
('ST009', 'Hendra', 'Male'),
('ST010', 'Lisa', 'Female');


INSERT INTO Customer (CustomerID, CustomerName, CustomerGender, CustomerAddress, CustomerPhoneNumber) VALUES
('CU001', 'Andi', 'Male', 'Jl. Merdeka Street', '(+62)812345678'),
('CU002', 'Bunga', 'Female', 'Jl. Kenangan Street', '(+62)812345679'),
('CU003', 'Cici', 'Female', 'Jl. Sudirman Street', '(+62)812345670'),
('CU004', 'Dodi', 'Male', 'Jl. Thamrin Street', '(+62)812345671'),
('CU005', 'Eka', 'Female', 'Jl. Gajah Mada Street', '(+62)812345672'),
('CU006', 'Fajar', 'Male', 'Jl. Diponegoro Street', '(+62)812345673'),
('CU007', 'Gina', 'Female', 'Jl. Yos Sudarso Street', '(+62)812345674'),
('CU008', 'Hani', 'Female', 'Jl. Ahmad Yani Street', '(+62)812345675'),
('CU009', 'Iwan', 'Male', 'Jl. S. Parman Street', '(+62)812345676'),
('CU010', 'Joko', 'Male', 'Jl. Gatot Subroto Street', '(+62)812345677');

INSERT INTO Store (StoreID, StoreName, StoreAddress, StorePhoneNumber) VALUES
('SO001', 'McDEnald Kebon Jeruk', 'Jl. Kebon Jeruk Street', '(021)1234567'),
('SO002', 'McDEnald Sudirman', 'Jl. Sudirman Street', '(021)1234568'),
('SO003', 'McDEnald Thamrin', 'Jl. Thamrin Street', '(021)1234569'),
('SO004', 'McDEnald Senayan', 'Jl. Senayan Street', '(021)1234570'),
('SO005', 'McDEnald Blok M', 'Jl. Blok M Street', '(021)1234571'),
('SO006', 'McDEnald Tebet', 'Jl. Tebet Street', '(021)1234572'),
('SO007', 'McDEnald Kelapa Gading', 'Jl. Kelapa Gading Street', '(021)1234573'),
('SO008', 'McDEnald Kemang', 'Jl. Kemang Street', '(021)1234574'),
('SO009', 'McDEnald Cilandak', 'Jl. Cilandak Street', '(021)1234575'),
('SO010', 'McDEnald Pondok Indah', 'Jl. Pondok Indah Street', '(021)1234576');

INSERT INTO Product (ProductID, ProductName, ProductTypeID, ProductPrice) VALUES
('PR001', 'BigMac', 'PT002', 50000.00),
('PR002', 'McNuggets', 'PT003', 35000.00),
('PR003', 'FiletOFish', 'PT006', 45000.00),
('PR004', 'McCafeLatte', 'PT007', 25000.00),
('PR005', 'HappyMeal', 'PT009', 40000.00),
('PR006', 'FrenchFries', 'PT004', 20000.00),
('PR007', 'Sundae', 'PT004', 15000.00),
('PR008', 'McChicken', 'PT003', 30000.00),
('PR009', 'EggMuffin', 'PT001', 35000.00),
('PR010', 'Cokes', 'PT010', 10000.00);


INSERT INTO Transactions (TransactionID, TransactionDate, StaffID, CustomerID, StoreID, PaymentMethodID) VALUES
('TR001', '2024-06-01 10:00:00', 'ST001', 'CU001', 'SO001', 'PM001'),
('TR002', '2024-06-02 11:00:00', 'ST002', 'CU002', 'SO002', 'PM002'),
('TR003', '2024-06-03 12:00:00', 'ST003', 'CU003', 'SO003', 'PM003'),
('TR004', '2024-06-04 13:00:00', 'ST004', 'CU004', 'SO004', 'PM004'),
('TR005', '2024-06-05 14:00:00', 'ST005', 'CU005', 'SO005', 'PM005'),
('TR006', '2024-06-06 15:00:00', 'ST006', 'CU006', 'SO006', 'PM006'),
('TR007', '2024-06-07 16:00:00', 'ST007', 'CU007', 'SO007', 'PM007'),
('TR008', '2024-06-08 17:00:00', 'ST008', 'CU008', 'SO008', 'PM008'),
('TR009', '2024-06-09 18:00:00', 'ST009', 'CU009', 'SO009', 'PM009'),
('TR010', '2024-06-10 19:00:00', 'ST010', 'CU010', 'SO010', 'PM010'),
('TR011', '2024-06-11 20:00:00', 'ST001', 'CU002', 'SO001', 'PM001'),
('TR012', '2024-06-12 21:00:00', 'ST002', 'CU003', 'SO002', 'PM002'),
('TR013', '2024-06-13 22:00:00', 'ST003', 'CU004', 'SO003', 'PM003'),
('TR014', '2024-06-14 23:00:00', 'ST004', 'CU005', 'SO004', 'PM004'),
('TR015', '2024-06-15 09:00:00', 'ST005', 'CU006', 'SO005', 'PM005');

INSERT INTO TransactionDetail (TransactionID, ProductID, TransactionQuantity) VALUES
('TR001', 'PR001', 2),
('TR001', 'PR002', 1),
('TR002', 'PR003', 1),
('TR002', 'PR004', 2),
('TR003', 'PR005', 1),
('TR003', 'PR006', 1),
('TR004', 'PR007', 1),
('TR004', 'PR008', 2),
('TR005', 'PR009', 2),
('TR005', 'PR010', 3),
('TR006', 'PR001', 1),
('TR006', 'PR002', 1),
('TR007', 'PR003', 1),
('TR007', 'PR004', 2),
('TR008', 'PR005', 1),
('TR008', 'PR006', 2),
('TR009', 'PR007', 1),
('TR009', 'PR008', 1),
('TR010', 'PR009', 2),
('TR010', 'PR010', 1),
('TR011', 'PR001', 2),
('TR011', 'PR002', 1),
('TR012', 'PR003', 1),
('TR012', 'PR004', 2),
('TR013', 'PR005', 1);
