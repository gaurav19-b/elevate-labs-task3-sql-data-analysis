-- Ecommerce_SQL_Database Setup Script (Compatible with MySQL, PostgreSQL, and SQLite)
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    segment VARCHAR(40) NOT NULL,
    city VARCHAR(60) NOT NULL,
    region VARCHAR(30) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(50) NOT NULL,
    sub_category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    unit_cost DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    quantity INT NOT NULL,
    discount_pct DECIMAL(4,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    profit DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES (101, 'Aarav Sharma', 'aarav.sharma@example.com', 'Consumer', 'Pune', 'West', '2024-01-10');
INSERT INTO customers VALUES (102, 'Priya Nair', 'priya.nair@example.com', 'Corporate', 'Bengaluru', 'South', '2024-01-18');
INSERT INTO customers VALUES (103, 'Rohan Kulkarni', 'rohan.k@example.com', 'Consumer', 'Mumbai', 'West', '2024-02-02');
INSERT INTO customers VALUES (104, 'Ananya Iyer', 'ananya.iyer@example.com', 'Home Office', 'Chennai', 'South', '2024-02-14');
INSERT INTO customers VALUES (105, 'Vikram Deshmukh', 'vikram.d@example.com', 'Consumer', 'Nagpur', 'Central', '2024-02-25');
INSERT INTO customers VALUES (106, 'Neha Verma', 'neha.verma@example.com', 'Corporate', 'Delhi', 'North', '2024-03-04');
INSERT INTO customers VALUES (107, 'Siddharth Joshi', 'siddharth.j@example.com', 'Consumer', 'Jaipur', 'North', '2024-03-15');
INSERT INTO customers VALUES (108, 'Kavita Patil', 'kavita.patil@example.com', 'Home Office', 'Nashik', 'West', '2024-03-29');
INSERT INTO customers VALUES (109, 'Arjun Mehta', 'arjun.mehta@example.com', 'Corporate', 'Ahmedabad', 'West', '2024-04-07');
INSERT INTO customers VALUES (110, 'Pooja Chatterjee', 'pooja.c@example.com', 'Consumer', 'Kolkata', 'East', '2024-04-19');
INSERT INTO customers VALUES (111, 'Karan Malhotra', 'karan.m@example.com', 'Consumer', 'Chandigarh', 'North', '2024-05-03');
INSERT INTO customers VALUES (112, 'Sneha Reddy', 'sneha.reddy@example.com', 'Corporate', 'Hyderabad', 'South', '2024-05-16');
INSERT INTO customers VALUES (113, 'Aditya Rao', 'aditya.rao@example.com', 'Home Office', 'Kochi', 'South', '2024-06-01');
INSERT INTO customers VALUES (114, 'Meera Sengupta', 'meera.s@example.com', 'Consumer', 'Bhubaneswar', 'East', '2024-06-14');
INSERT INTO customers VALUES (115, 'Nikhil Kapoor', 'nikhil.k@example.com', 'Corporate', 'Indore', 'Central', '2024-06-27');
INSERT INTO customers VALUES (116, 'Divya Hegde', 'divya.hegde@example.com', 'Consumer', 'Mysuru', 'South', '2024-07-08');
INSERT INTO customers VALUES (117, 'Harshvardhan Pawar', 'harsh.p@example.com', 'Home Office', 'Chhatrapati Sambhajinagar', 'West', '2024-07-21');
INSERT INTO customers VALUES (118, 'Ritu Bansal', 'ritu.bansal@example.com', 'Consumer', 'Lucknow', 'North', '2024-08-05');
INSERT INTO customers VALUES (119, 'Manish Tiwari', 'manish.t@example.com', 'Corporate', 'Bhopal', 'Central', '2024-08-19');
INSERT INTO customers VALUES (120, 'Tanvi Gokhale', 'tanvi.g@example.com', 'Consumer', 'Thane', 'West', '2024-09-02');
INSERT INTO customers VALUES (121, 'Suresh Chavan', 'suresh.c@example.com', 'Consumer', 'Kolhapur', 'West', '2024-09-10');
INSERT INTO customers VALUES (122, 'Pallavi Mishra', 'pallavi.m@example.com', 'Home Office', 'Patna', 'East', '2024-09-15');
INSERT INTO customers VALUES (123, 'Deepak Saxena', 'deepak.s@example.com', 'Corporate', 'Agra', 'North', '2024-09-22');
INSERT INTO customers VALUES (124, 'Shruti Kamat', 'shruti.k@example.com', 'Consumer', 'Goa', 'West', '2024-10-01');
INSERT INTO customers VALUES (125, 'Pranav Nambiar', 'pranav.n@example.com', 'Consumer', 'Coimbatore', 'South', '2024-10-08');

INSERT INTO products VALUES (201, 'Wireless Mechanical Keyboard', 'Electronics', 'Accessories', 3499.00, 2100.00);
INSERT INTO products VALUES (202, 'USB-C Multiport Hub', 'Electronics', 'Accessories', 2299.00, 1350.00);
INSERT INTO products VALUES (203, '27-Inch IPS Monitor', 'Electronics', 'Displays', 18499.00, 13800.00);
INSERT INTO products VALUES (204, 'Noise-Cancelling Headphones', 'Electronics', 'Audio', 6999.00, 4400.00);
INSERT INTO products VALUES (205, 'Ergonomic Mesh Office Chair', 'Furniture', 'Seating', 11999.00, 7800.00);
INSERT INTO products VALUES (206, 'Standing Desk Converter', 'Furniture', 'Desks', 8999.00, 5600.00);
INSERT INTO products VALUES (207, 'Solid Wood Bookshelf', 'Furniture', 'Storage', 7499.00, 4900.00);
INSERT INTO products VALUES (208, 'Under-Desk Drawer Unit', 'Furniture', 'Storage', 3299.00, 2000.00);
INSERT INTO products VALUES (209, 'A4 Premium Copy Paper (5-Pack)', 'Office Supplies', 'Paper', 1450.00, 920.00);
INSERT INTO products VALUES (210, 'Heavy-Duty Stapler & Punch Set', 'Office Supplies', 'Desk Tools', 899.00, 510.00);
INSERT INTO products VALUES (211, 'Executive Gel Pen Box (24 pcs)', 'Office Supplies', 'Writing', 649.00, 350.00);
INSERT INTO products VALUES (212, 'Thermal Label Printer', 'Office Supplies', 'Printers', 5499.00, 3650.00);
INSERT INTO products VALUES (213, 'Smart Fitness Band', 'Electronics', 'Wearables', 2799.00, 1750.00);
INSERT INTO products VALUES (214, 'Portable SSD 1TB', 'Electronics', 'Storage', 7299.00, 5150.00);
INSERT INTO products VALUES (215, 'LED Desk Lamp with Dimmer', 'Furniture', 'Lighting', 1599.00, 950.00);

INSERT INTO orders VALUES (1001, 107, 204, '2025-03-13', '2025-03-18', 3, 0.05, 19947.15, 6747.15, 'Credit Card', 'Shipped');
INSERT INTO orders VALUES (1002, 119, 207, '2025-03-29', '2025-04-03', 2, 0.05, 14248.10, 4448.10, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1003, 102, 208, '2025-07-11', '2025-07-15', 2, 0.00, 6598.00, 2598.00, 'UPI', 'Shipped');
INSERT INTO orders VALUES (1004, 112, 210, '2026-04-20', '2026-04-23', 4, 0.15, 3056.60, 1016.60, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1005, 116, 215, '2025-09-01', '2025-09-02', 4, 0.05, 6076.20, 2276.20, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1006, 119, 207, '2025-06-16', '2025-06-18', 3, 0.00, 22497.00, 7797.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1007, 114, 202, '2025-12-12', '2025-12-17', 1, 0.00, 2299.00, 949.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1008, 115, 212, '2026-05-24', '2026-05-27', 5, 0.10, 0.00, -18250.00, 'UPI', 'Returned');
INSERT INTO orders VALUES (1009, 104, 202, '2026-01-25', '2026-01-27', 2, 0.00, 4598.00, 1898.00, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1010, 118, 210, '2025-07-21', '2025-07-25', 2, 0.00, 0.00, -1020.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1011, 108, 205, '2025-02-22', '2025-02-24', 3, 0.00, 35997.00, 12597.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1012, 113, 209, '2025-03-06', '2025-03-07', 3, 0.15, 3697.50, 937.50, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1013, 112, 208, '2026-05-14', '2026-05-15', 5, 0.05, 15670.25, 5670.25, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1014, 101, 211, '2025-08-19', '2025-08-21', 3, 0.00, 1947.00, 897.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1015, 107, 209, '2025-02-02', '2025-02-07', 2, 0.00, 2900.00, 1060.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1016, 108, 206, '2026-04-07', '2026-04-10', 2, 0.05, 17098.10, 5898.10, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1017, 114, 207, '2025-07-26', '2025-07-28', 2, 0.00, 14998.00, 5198.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1018, 113, 203, '2025-04-06', '2025-04-10', 5, 0.00, 0.00, -69000.00, 'Cash on Delivery', 'Returned');
INSERT INTO orders VALUES (1019, 107, 213, '2026-06-25', '2026-06-29', 5, 0.05, 13295.25, 4545.25, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1020, 119, 206, '2025-01-28', '2025-02-01', 2, 0.00, 17998.00, 6798.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1021, 111, 210, '2026-04-18', '2026-04-19', 5, 0.10, 4045.50, 1495.50, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1022, 120, 213, '2025-12-25', '2025-12-28', 1, 0.05, 2659.05, 909.05, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1023, 101, 203, '2026-01-09', '2026-01-10', 1, 0.10, 16649.10, 2849.10, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1024, 117, 210, '2026-05-25', '2026-05-27', 2, 0.10, 1618.20, 598.20, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1025, 105, 201, '2025-04-23', '2025-04-25', 1, 0.05, 3324.05, 1224.05, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1026, 105, 201, '2025-05-10', '2025-05-15', 1, 0.05, 3324.05, 1224.05, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1027, 106, 207, '2025-07-03', '2025-07-06', 2, 0.05, 14248.10, 4448.10, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1028, 120, 202, '2026-05-26', '2026-05-27', 4, 0.05, 8736.20, 3336.20, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1029, 106, 213, '2026-02-07', '2026-02-09', 2, 0.10, 5038.20, 1538.20, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1030, 120, 207, '2025-12-04', '2025-12-05', 2, 0.00, 14998.00, 5198.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1031, 118, 207, '2025-09-20', '2025-09-24', 5, 0.00, 37495.00, 12995.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1032, 120, 212, '2025-10-31', '2025-11-04', 1, 0.00, 5499.00, 1849.00, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1033, 109, 209, '2025-07-27', '2025-07-30', 2, 0.05, 2755.00, 915.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1034, 120, 211, '2026-02-26', '2026-03-02', 1, 0.10, 0.00, -350.00, 'Debit Card', 'Returned');
INSERT INTO orders VALUES (1035, 116, 214, '2025-06-02', '2025-06-07', 1, 0.05, 6934.05, 1784.05, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1036, 102, 206, '2025-06-10', '2025-06-14', 2, 0.15, 15298.30, 4098.30, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1037, 116, 204, '2026-02-05', '2026-02-06', 5, 0.05, 33245.25, 11245.25, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1038, 119, 206, '2026-03-14', '2026-03-17', 5, 0.15, 38245.75, 10245.75, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1039, 101, 212, '2026-03-29', '2026-04-02', 5, 0.00, 27495.00, 9245.00, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1040, 104, 203, '2025-06-21', '2025-06-25', 1, 0.00, 0.00, -13800.00, 'Cash on Delivery', 'Returned');
INSERT INTO orders VALUES (1041, 114, 205, '2025-02-06', '2025-02-11', 4, 0.05, 45596.20, 14396.20, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1042, 103, 212, '2025-07-10', '2025-07-15', 1, 0.10, 4949.10, 1299.10, 'UPI', 'Shipped');
INSERT INTO orders VALUES (1043, 103, 202, '2025-11-19', '2025-11-21', 1, 0.00, 0.00, -1350.00, 'Credit Card', 'Returned');
INSERT INTO orders VALUES (1044, 110, 202, '2025-04-14', '2025-04-15', 1, 0.00, 2299.00, 949.00, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1045, 116, 207, '2026-06-22', '2026-06-25', 3, 0.00, 22497.00, 7797.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1046, 113, 212, '2025-02-05', '2025-02-10', 1, 0.00, 5499.00, 1849.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1047, 108, 214, '2026-04-16', '2026-04-20', 4, 0.10, 26276.40, 5676.40, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1048, 119, 209, '2025-05-30', '2025-06-01', 1, 0.15, 1232.50, 312.50, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1049, 120, 210, '2026-03-20', '2026-03-25', 4, 0.05, 3416.20, 1376.20, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1050, 112, 212, '2025-12-16', '2025-12-19', 3, 0.10, 14847.30, 3897.30, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1051, 118, 212, '2025-04-30', '2025-05-03', 1, 0.05, 5224.05, 1574.05, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1052, 105, 210, '2025-02-27', '2025-03-01', 3, 0.00, 2697.00, 1167.00, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1053, 116, 209, '2025-09-29', '2025-10-04', 3, 0.15, 3697.50, 937.50, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1054, 103, 212, '2025-03-27', '2025-03-28', 1, 0.05, 5224.05, 1574.05, 'Net Banking', 'Shipped');
INSERT INTO orders VALUES (1055, 105, 215, '2026-03-29', '2026-04-02', 1, 0.10, 1439.10, 489.10, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1056, 116, 205, '2025-10-16', '2025-10-21', 5, 0.10, 53995.50, 14995.50, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1057, 105, 204, '2025-08-11', '2025-08-13', 1, 0.10, 6299.10, 1899.10, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1058, 101, 208, '2026-05-31', '2026-06-02', 3, 0.15, 8412.45, 2412.45, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1059, 120, 208, '2026-01-15', '2026-01-16', 2, 0.00, 6598.00, 2598.00, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1060, 119, 211, '2026-02-21', '2026-02-23', 3, 0.10, 1752.30, 702.30, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1061, 113, 212, '2025-09-10', '2025-09-13', 5, 0.00, 27495.00, 9245.00, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1062, 117, 210, '2026-02-22', '2026-02-25', 3, 0.00, 2697.00, 1167.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1063, 118, 213, '2026-01-11', '2026-01-15', 2, 0.15, 4758.30, 1258.30, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1064, 104, 210, '2025-07-11', '2025-07-14', 3, 0.00, 2697.00, 1167.00, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1065, 116, 204, '2025-04-06', '2025-04-11', 1, 0.00, 6999.00, 2599.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1066, 113, 207, '2025-09-30', '2025-10-01', 1, 0.05, 0.00, -4900.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1067, 116, 209, '2025-01-19', '2025-01-20', 4, 0.15, 4930.00, 1250.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1068, 109, 203, '2026-03-31', '2026-04-04', 2, 0.00, 0.00, -27600.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1069, 119, 210, '2025-03-10', '2025-03-13', 5, 0.15, 3820.75, 1270.75, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1070, 120, 211, '2025-05-31', '2025-06-01', 3, 0.10, 1752.30, 702.30, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1071, 110, 210, '2025-05-13', '2025-05-16', 5, 0.00, 4495.00, 1945.00, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1072, 111, 202, '2025-01-09', '2025-01-11', 5, 0.10, 10345.50, 3595.50, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1073, 117, 213, '2025-06-17', '2025-06-19', 4, 0.15, 9516.60, 2516.60, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1074, 102, 205, '2026-02-26', '2026-03-01', 3, 0.15, 30597.45, 7197.45, 'UPI', 'Shipped');
INSERT INTO orders VALUES (1075, 120, 201, '2025-10-28', '2025-11-01', 5, 0.00, 17495.00, 6995.00, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1076, 119, 213, '2026-06-15', '2026-06-18', 2, 0.05, 5318.10, 1818.10, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1077, 118, 212, '2026-04-21', '2026-04-26', 4, 0.00, 21996.00, 7396.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1078, 103, 213, '2025-07-10', '2025-07-14', 2, 0.00, 5598.00, 2098.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1079, 101, 206, '2025-06-22', '2025-06-27', 3, 0.00, 26997.00, 10197.00, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1080, 111, 212, '2025-08-15', '2025-08-18', 3, 0.10, 14847.30, 3897.30, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1081, 118, 215, '2026-06-10', '2026-06-11', 1, 0.00, 1599.00, 649.00, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1082, 116, 207, '2025-01-12', '2025-01-14', 1, 0.05, 0.00, -4900.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1083, 108, 210, '2025-03-31', '2025-04-02', 2, 0.10, 1618.20, 598.20, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1084, 105, 209, '2026-05-17', '2026-05-18', 2, 0.05, 2755.00, 915.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1085, 120, 213, '2025-09-10', '2025-09-12', 2, 0.15, 4758.30, 1258.30, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1086, 115, 209, '2025-08-30', '2025-09-02', 1, 0.00, 1450.00, 530.00, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1087, 101, 206, '2025-08-12', '2025-08-13', 1, 0.00, 8999.00, 3399.00, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1088, 117, 213, '2025-04-15', '2025-04-18', 1, 0.00, 2799.00, 1049.00, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1089, 116, 207, '2026-03-13', '2026-03-18', 4, 0.10, 26996.40, 7396.40, 'Cash on Delivery', 'Shipped');
INSERT INTO orders VALUES (1090, 110, 210, '2025-03-26', '2025-03-27', 2, 0.00, 0.00, -1020.00, 'UPI', 'Returned');
INSERT INTO orders VALUES (1091, 119, 213, '2026-03-22', '2026-03-23', 3, 0.10, 7557.30, 2307.30, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1092, 108, 207, '2026-03-14', '2026-03-17', 1, 0.00, 7499.00, 2599.00, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1093, 112, 201, '2026-01-24', '2026-01-27', 4, 0.10, 12596.40, 4196.40, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1094, 116, 215, '2025-03-16', '2025-03-19', 5, 0.15, 0.00, -4750.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1095, 102, 206, '2025-12-01', '2025-12-04', 1, 0.00, 8999.00, 3399.00, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1096, 120, 209, '2025-12-01', '2025-12-05', 4, 0.00, 0.00, -3680.00, 'Credit Card', 'Returned');
INSERT INTO orders VALUES (1097, 119, 201, '2025-05-18', '2025-05-19', 3, 0.15, 8922.45, 2622.45, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1098, 120, 208, '2025-02-22', '2025-02-24', 3, 0.00, 9897.00, 3897.00, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1099, 111, 211, '2025-07-02', '2025-07-05', 2, 0.00, 0.00, -700.00, 'Net Banking', 'Returned');
INSERT INTO orders VALUES (1100, 108, 204, '2025-07-14', '2025-07-17', 1, 0.05, 6649.05, 2249.05, 'Credit Card', 'Shipped');
INSERT INTO orders VALUES (1101, 119, 203, '2026-04-11', '2026-04-15', 3, 0.15, 47172.45, 5772.45, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1102, 106, 201, '2026-06-08', '2026-06-10', 3, 0.00, 0.00, -6300.00, 'Credit Card', 'Returned');
INSERT INTO orders VALUES (1103, 117, 214, '2025-03-14', '2025-03-16', 1, 0.15, 6204.15, 1054.15, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1104, 115, 208, '2025-02-17', '2025-02-22', 4, 0.05, 12536.20, 4536.20, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1105, 104, 201, '2025-09-10', '2025-09-14', 1, 0.05, 0.00, -2100.00, 'Credit Card', 'Returned');
INSERT INTO orders VALUES (1106, 114, 208, '2026-06-10', '2026-06-13', 1, 0.15, 2804.15, 804.15, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1107, 115, 207, '2026-05-23', '2026-05-28', 4, 0.05, 28496.20, 8896.20, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1108, 106, 203, '2026-04-30', '2026-05-04', 2, 0.00, 36998.00, 9398.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1109, 117, 207, '2025-05-06', '2025-05-10', 4, 0.00, 29996.00, 10396.00, 'UPI', 'Delivered');
INSERT INTO orders VALUES (1110, 113, 204, '2026-01-29', '2026-02-01', 1, 0.10, 6299.10, 1899.10, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1111, 118, 215, '2026-01-04', '2026-01-08', 2, 0.00, 3198.00, 1298.00, 'Credit Card', 'Delivered');
INSERT INTO orders VALUES (1112, 109, 205, '2025-10-09', '2025-10-11', 4, 0.10, 43196.40, 11996.40, 'Debit Card', 'Delivered');
INSERT INTO orders VALUES (1113, 113, 206, '2025-10-16', '2025-10-21', 3, 0.00, 0.00, -16800.00, 'Cash on Delivery', 'Returned');
INSERT INTO orders VALUES (1114, 106, 206, '2025-12-16', '2025-12-19', 5, 0.10, 0.00, -28000.00, 'UPI', 'Returned');
INSERT INTO orders VALUES (1115, 103, 203, '2025-08-11', '2025-08-13', 5, 0.15, 78620.75, 9620.75, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1116, 111, 204, '2026-05-19', '2026-05-22', 5, 0.00, 0.00, -22000.00, 'UPI', 'Returned');
INSERT INTO orders VALUES (1117, 102, 215, '2026-03-11', '2026-03-16', 2, 0.00, 3198.00, 1298.00, 'Cash on Delivery', 'Delivered');
INSERT INTO orders VALUES (1118, 106, 210, '2025-08-13', '2025-08-17', 4, 0.10, 3236.40, 1196.40, 'Net Banking', 'Delivered');
INSERT INTO orders VALUES (1119, 115, 201, '2025-05-19', '2025-05-23', 1, 0.15, 2974.15, 874.15, 'Debit Card', 'Shipped');
INSERT INTO orders VALUES (1120, 103, 201, '2025-01-10', '2025-01-15', 4, 0.00, 13996.00, 5596.00, 'Net Banking', 'Delivered');

