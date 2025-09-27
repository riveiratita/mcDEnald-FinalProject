-- Insert into Transactions table
INSERT INTO Transactions (TransactionID, TransactionDate, CustomerID, StaffID, StoreID, PaymentMethodID)
VALUES 
    ('TR001', '2024-06-18 10:00:00', 'CU001', 'ST001', 'SO001', 'PM001'),
    ('TR002', '2024-06-18 11:30:00', 'CU002', 'ST002', 'SO002', 'PM002'),
    ('TR003', '2024-06-18 13:15:00', 'CU003', 'ST003', 'SO003', 'PM003');

-- Insert into TransactionDetail table for TR001
INSERT INTO TransactionDetail (TransactionID, ProductID, TransactionQuantity)
VALUES 
    ('TR001', 'PR001', 2),
    ('TR001', 'PR003', 1),
    ('TR001', 'PR005', 3);

-- Insert into TransactionDetail table for TR002
INSERT INTO TransactionDetail (TransactionID, ProductID, TransactionQuantity)
VALUES 
    ('TR002', 'PR002', 1),
    ('TR002', 'PR004', 2);

-- Insert into TransactionDetail table for TR003
INSERT INTO TransactionDetail (TransactionID, ProductID, TransactionQuantity)
VALUES 
    ('TR003', 'PR001', 1),
    ('TR003', 'PR003', 2),
    ('TR003', 'PR006', 1);
