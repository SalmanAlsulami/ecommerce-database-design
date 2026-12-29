USE ecommerce_portfolio;

INSERT INTO cities
    (city_id, city_name, region)
VALUES
    (1, 'Makkah', 'Makkah'),
    (2, 'Riyadh', 'Riyadh'),
    (3, 'Jeddah', 'Makkah'),
    (4, 'Dammam', 'Eastern Province'),
    (5, 'Al Bahah', 'Al Bahah'),
    (6, 'Abha', 'Asir'),
    (7, 'Taif', 'Makkah'),
    (8, 'Tabuk', 'Tabuk'),
    (9, 'Hail', 'Hail'),
    (10, 'Madinah', 'Madinah'),
    (11, 'Al Khobar', 'Eastern Province'),
    (12, 'Buraidah', 'Al Qassim'),
    (13, 'Sakaka', 'Al Jawf');

INSERT INTO customers
    (customer_id, first_name, last_name, email, phone, city_id, is_active)
VALUES
    (1, 'Sara', 'Harbi', 'sara.harbi@example.com', NULL, 1, 1),
    (2, 'Faisal', 'Qahtani', 'faisal.qahtani@example.com', '+966 50 000 0102', 2, 1),
    (3, 'Reem', 'Zahrani', 'reem.zahrani@example.com', '+966 50 000 0103', 3, 1),
    (4, 'Omar', 'Dosari', 'omar.dosari@example.com', NULL, 4, 1),
    (5, 'Noura', 'Ghamdi', 'noura.ghamdi@example.com', '+966 50 000 0105', 5, 1),
    (6, 'Khalid', 'Amri', 'khalid.amri@example.com', '+966 50 000 0106', 6, 1),
    (7, 'Hind', 'Mutairi', 'hind.mutairi@example.com', NULL, 7, 1),
    (8, 'Yousef', 'Anazi', 'yousef.anazi@example.com', '+966 50 000 0108', 8, 1),
    (9, 'Lama', 'Shammari', 'lama.shammari@example.com', '+966 50 000 0109', 9, 1),
    (10, 'Majed', 'Harbi', 'majed.harbi@example.com', NULL, 10, 1),
    (11, 'Abeer', 'Saleh', 'abeer.saleh@example.com', '+966 50 000 0111', 11, 1),
    (12, 'Saad', 'Otaibi', 'saad.otaibi@example.com', '+966 50 000 0112', 2, 0),
    (13, 'Haya', 'Fahad', 'haya.fahad@example.com', NULL, 12, 1),
    (14, 'Bader', 'Sulami', 'bader.sulami@example.com', '+966 50 000 0114', 3, 1),
    (15, 'Nouf', 'Rashid', 'nouf.rashid@example.com', NULL, 13, 0);

INSERT INTO products
    (product_id, sku, product_name, category, unit_price, quantity_in_stock)
VALUES
    (101, 'CBL-USBC-1M',   'USB-C Cable',       'Accessories',  29.95, 120),
    (102, 'CBL-USBC-2M',   'USB-C Cable',       'Accessories',  39.95,  74),
    (103, 'MSE-WL-BLK',    'Wireless Mouse',    'Electronics',  89.50,  32),
    (104, 'KBD-CMP-AR',    'Arabic Keyboard',   'Electronics', 149.00,  18),
    (105, 'STD-LAP-AL',    'Laptop Stand',      'Office',      119.75,  14),
    (106, 'PAD-DSK-GRY',   'Felt Desk Mat',     'Office',       49.90,  27),
    (107, 'HUB-USBC-4P',   'Four-Port USB Hub', 'Electronics',  99.00,   0),
    (108, 'NBK-A5-DOT',    'Dotted Notebook',   'Stationery',   18.50,  95),
    (109, 'PEN-GEL-3PK',   'Gel Pen Set',       'Stationery',   12.75,  60),
    (110, 'MUG-TRV-350',   'Travel Mug',        'Drinkware',    64.50,  21),
    (111, 'SLV-LAP-14',    '14-inch Sleeve',    'Accessories',  79.00,  16),
    (112, 'CLP-CBL-6PK',   'Cable Clip Set',    'Accessories',   9.95,  88);

INSERT INTO orders
    (order_id, customer_id, order_date, status)
VALUES
    (1001,  1, '2025-01-04', 'delivered'),
    (1002,  2, '2025-01-13', 'delivered'),
    (1003, 12, '2025-01-25', 'delivered'),
    (1004,  3, '2025-02-03', 'delivered'),
    (1005,  4, '2025-02-14', 'cancelled'),
    (1006,  1, '2025-02-27', 'delivered'),
    (1007,  5, '2025-03-02', 'delivered'),
    (1008,  6, '2025-03-12', 'delivered'),
    (1009,  7, '2025-03-26', 'delivered'),
    (1010,  2, '2025-04-01', 'delivered'),
    (1011,  8, '2025-04-11', 'delivered'),
    (1012,  9, '2025-04-22', 'delivered'),
    (1013, 10, '2025-05-05', 'delivered'),
    (1014, 11, '2025-05-14', 'delivered'),
    (1015,  3, '2025-05-29', 'delivered'),
    (1016, 13, '2025-06-02', 'delivered'),
    (1017,  1, '2025-06-21', 'shipped'),
    (1018,  4, '2025-06-26', 'processing'),
    (1019,  7, '2025-06-29', 'pending'),
    (1020,  2, '2025-06-30', 'processing');

INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    (1001, 101, 2,  24.95),
    (1001, 102, 1,  34.95),
    (1002, 103, 1,  89.50),
    (1002, 106, 1,  49.90),
    (1003, 108, 3,  18.50),
    (1003, 109, 2,  12.75),
    (1004, 104, 1, 149.00),
    (1004, 103, 1,  89.50),
    (1005, 107, 1,  99.00),
    (1005, 101, 1,  29.95),
    (1006, 105, 1, 119.75),
    (1006, 112, 2,   9.95),
    (1007, 110, 2,  64.50),
    (1008, 107, 1,  99.00),
    (1008, 102, 2,  39.95),
    (1009, 111, 1,  79.00),
    (1009, 108, 2,  18.50),
    (1010, 101, 3,  29.95),
    (1010, 112, 1,   9.95),
    (1011, 104, 1, 139.00),
    (1011, 106, 1,  49.90),
    (1012, 108, 4,  18.50),
    (1012, 109, 1,  12.75),
    (1013, 105, 1, 119.75),
    (1013, 111, 1,  79.00),
    (1014, 110, 1,  64.50),
    (1014, 109, 2,  12.75),
    (1015, 103, 1,  89.50),
    (1015, 101, 1,  29.95),
    (1015, 112, 1,   9.95),
    (1016, 106, 2,  49.90),
    (1016, 108, 1,  18.50),
    (1017, 102, 1,  39.95),
    (1017, 111, 1,  79.00),
    (1018, 104, 1, 149.00),
    (1018, 103, 1,  89.50),
    (1019, 110, 1,  64.50),
    (1019, 112, 2,   9.95),
    (1020, 105, 1, 119.75),
    (1020, 106, 1,  49.90);

INSERT INTO payments
    (payment_id, order_id, payment_date, amount, payment_method)
VALUES
    (5001, 1001, '2025-01-04',  84.85, 'mada'),
    (5002, 1002, '2025-01-13', 139.40, 'credit_card'),
    (5003, 1003, '2025-01-27',  81.00, 'cash_on_delivery'),
    (5004, 1004, '2025-02-03', 238.50, 'apple_pay'),
    (5005, 1006, '2025-02-27', 139.65, 'mada'),
    (5006, 1007, '2025-03-02', 129.00, 'credit_card'),
    (5007, 1008, '2025-03-12', 100.00, 'bank_transfer'),
    (5008, 1008, '2025-03-13',  78.90, 'bank_transfer'),
    (5009, 1009, '2025-03-26', 116.00, 'apple_pay'),
    (5010, 1010, '2025-04-01',  99.80, 'mada'),
    (5011, 1011, '2025-04-11', 188.90, 'credit_card'),
    (5012, 1012, '2025-04-23',  86.75, 'cash_on_delivery'),
    (5013, 1013, '2025-05-05', 198.75, 'mada'),
    (5014, 1014, '2025-05-14',  90.00, 'apple_pay'),
    (5015, 1015, '2025-05-29', 129.40, 'credit_card'),
    (5016, 1016, '2025-06-02', 118.30, 'mada'),
    (5017, 1017, '2025-06-21', 118.95, 'apple_pay'),
    (5018, 1018, '2025-06-26', 100.00, 'bank_transfer'),
    (5019, 1020, '2025-06-30', 169.65, 'mada');
