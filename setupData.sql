
INSERT INTO Location (location_id, address, city, state, zip, name, business_hours) VALUES
(1, '123 Center St', 'Provo', 'UT', '84601', 'Smith’s – Provo', 'Mon–Sun 7am–11pm'),
(2, '55 University Pkwy', 'Orem', 'UT', '84058', 'Gym 24/7 – Orem', '24/7'),
(3, '800 N State St', 'Orem', 'UT', '84057', 'Office Park – Bldg C', 'Mon–Fri 8am–6pm');


INSERT INTO Machine (machine_id, location_id, model, install_date, status) VALUES
(1, 1, 'Seaga Infinity',  '2025-08-15', 'Active'),
(2, 1, 'Royal Vendors 804','2025-09-01', 'Active'),
(3, 2, 'Vendo 721',       '2025-09-05', 'Active'),
(4, 3, 'AMS 39',          '2025-09-10', 'Maintenance');


INSERT INTO Product (product_id, brand, category, size, MSRP) VALUES
(1, 'Coke',     'Soda',   '12oz', 1.50),
(2, 'Diet Coke','Soda',   '12oz', 1.50),
(3, 'Monster',  'Energy', '16oz', 3.49),
(4, 'Red Bull', 'Energy', '8.4oz',2.99),
(5, 'Lays BBQ', 'Snack',  '2.5oz',1.99),
(6, 'Doritos',  'Snack',  '2.75oz',2.19),
(7, 'Dasani',   'Water',  '16.9oz',1.29),
(8, 'Snickers', 'Snack',  '1.86oz',1.49);


INSERT INTO PaymentMethod (payment_method_id, name) VALUES
(1,'Cash'),(2,'Card'),(3,'NFC');


INSERT INTO Staff (staff_id, name, phone, role) VALUES
(1, 'Ava Driver',  '801-555-0101', 'staff'),
(2, 'Noah Tech',   '801-555-0102', 'staff'),
(3, 'Owner Jake',  '801-555-0103', 'manager');


INSERT INTO Slot (slot_id, machine_id, code, product_id, capacity, current_price, parlevel) VALUES
(1, 1, 'A1', 1, 40, 2.00, 30),  
(2, 1, 'A2', 2, 40, 2.00, 30),  
(3, 1, 'B1', 5, 30, 2.25, 20),  
(4, 1, 'B2', 8, 30, 2.00, 20),  

(5, 2, 'A1', 3, 36, 3.99, 30),  
(6, 2, 'A2', 4, 36, 3.49, 30),  
(7, 2, 'B1', 7, 40, 1.75, 30),  

(8, 3, 'A1', 3, 36, 4.25, 30),  
(9, 3, 'B1', 6, 30, 2.50, 20);  


INSERT INTO RestockEvent (restock_id, machine_id, staff_id, restock_timestamp, notes) VALUES
(1, 1, 1, '2025-09-15 10:05:00', 'Morning route – Smith’s M1'),
(2, 1, 1, '2025-09-18 09:55:00', 'Top-off before weekend'),
(3, 2, 1, '2025-09-16 11:30:00', 'Energy drinks flying'),
(4, 3, 1, '2025-09-16 08:10:00', 'Gym restock');

INSERT INTO RestockLine (restockLine_id, restock_id, slot_id, quantityAdded, endingCount) VALUES

(1, 1, 1, 20, 35),  
(2, 1, 2, 20, 34),
(3, 1, 3, 15, 25),
(4, 1, 4, 15, 25),

(5, 3, 5, 24, 33),
(6, 3, 6, 24, 32),
(7, 3, 7, 30, 38),

(8, 4, 8, 24, 34),
(9, 4, 9, 18, 26),

(10, 2, 1, 10, 28),
(11, 2, 2, 10, 27),
(12, 2, 3, 8,  22);

INSERT INTO `Transaction` (machine_id, slot_id, payment_method_id, qty, unitPrice, txnTimestamp) VALUES
(1, 1, 2, 1, 2.00, '2025-09-15 12:10:00'),
(1, 1, 3, 1, 2.00, '2025-09-15 12:45:00'),
(1, 3, 2, 1, 2.25, '2025-09-15 13:05:00'),
(1, 4, 1, 1, 2.00, '2025-09-15 14:20:00'),
(2, 5, 3, 1, 3.99, '2025-09-16 09:15:00'),
(2, 6, 2, 1, 3.49, '2025-09-16 10:05:00'),
(2, 7, 2, 2, 1.75, '2025-09-16 10:06:00'),
(3, 8, 3, 1, 4.25, '2025-09-16 18:30:00'),
(3, 9, 2, 1, 2.50, '2025-09-16 18:35:00'),
(1, 2, 2, 1, 2.00, '2025-09-17 11:10:00'),
(1, 1, 2, 1, 2.00, '2025-09-17 12:55:00'),
(1, 3, 3, 1, 2.25, '2025-09-18 09:40:00'),
(1, 1, 1, 1, 2.00, '2025-09-18 11:05:00');
