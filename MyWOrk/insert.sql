USE grocery_store;

INSERT INTO product (
    barcode,
    product_name,
    selling_price,
    weighted_avg_cost,
    quantity_in_stock,
    low_stock_threshold
)
VALUES
    ('101', 'Rice', 10.99, 7.9900, 50, 10),
    ('102', 'Yogurt', 4.99, 2.4900, 35, 10),
    ('103', 'Lentils', 3.49, 1.9900, 40, 10),
    ('104', 'Milk', 4.49, 2.9900, 30, 10),
    ('105', 'Bread', 2.99, 1.5000, 25, 8),
    ('106', 'Eggs', 1.99, 0.8000, 5, 10),
    ('107', 'Chocolate Bar', 1.50, 0.2500, 100, 20),
    ('108', 'Energy Drink', 3.49, 1.5000, 60, 15),
    ('109', 'Frozen Pizza', 7.99, 5.9900, 0, 5),
    ('110', 'Olive Oil', 20.99, 15.4900, 20, 5);

    INSERT INTO employee (
    employee_name,
    date_of_birth,
    hiring_date,
    employee_role
)
VALUES
    ('Malek Atiyeh', '2000-07-21', '2024-01-01', 'Owner'),
    ('Mike tyson', '1990-06-15', '2024-02-01', 'Manager'),
    ('John Smith', '2000-03-10', '2024-03-01', 'Cashier'),
    ('Alex Brown', '2002-07-20', '2024-04-01', 'Cashier'),
    ('Adam White', '2004-09-12', '2024-05-01', 'Cashier');

INSERT INTO supplier (
    supplier_name,
    supplier_phone,
    supplier_address
)
VALUES
    ('Fresh Foods', '937-555-0101', 'Dayton, OH'),
    ('Global Foods', '937-555-0102', 'Cincinnati, OH'),
    ('Dairy Direct', '937-555-0103', 'Columbus, OH'),
    ('Snack Supply', '937-555-0104', 'Dayton, OH'),
    ('Premium Imports', '937-555-0105', NULL);

INSERT INTO receipt (
    employee_id,
    transaction_datetime,
    payment_method
)
VALUES
    (3, '2026-11-01 09:15:00', 'Cash'),
    (4, '2026-11-01 11:30:00', 'Card'),
    (5, '2026-11-02 12:45:00', 'Card'),
    (3, '2026-11-02 14:20:00', 'Cash'),
    (4, '2026-11-03 10:10:00', 'Cash'),
    (5, '2026-11-03 16:35:00', 'Card'),
    (3, '2026-11-04 13:25:00', 'Other'),
    (4, '2026-11-04 17:40:00', 'Card'),
    (5, '2026-11-05 09:50:00', 'Cash'),
    (3, '2026-11-05 15:15:00', 'Card');


INSERT INTO receipt_item (
    receipt_id,
    barcode,
    quantity_purchased,
    selling_price_at_sale,
    unit_cost_at_sale
)
VALUES
    (1, '101', 2, 10.99, 7.9900),
    (1, '102', 1, 4.99, 2.4900),

    (2, '104', 1, 4.49, 2.9900),
    (2, '105', 2, 2.99, 1.5000),

    (3, '103', 3, 3.49, 1.9900),
    (3, '110', 1, 20.99, 15.4900),

    (4, '107', 4, 1.50, 0.2500),
    (4, '108', 2, 3.49, 1.5000),

    (5, '106', 1, 1.99, 0.8000),
    (5, '105', 2, 2.99, 1.5000),

    (6, '101', 1, 10.99, 7.9900),
    (6, '110', 1, 20.99, 15.4900),

    (7, '102', 2, 4.99, 2.4900),
    (7, '104', 1, 4.49, 2.9900),

    (8, '108', 3, 3.49, 1.5000),
    (8, '107', 5, 1.50, 0.2500),

    (9, '103', 2, 3.49, 1.9900),
    (9, '101', 1, 10.99, 7.9900),

    (10, '105', 3, 2.99, 1.5000),
    (10, '106', 2, 1.99, 0.8000);


INSERT INTO inventory_adjustment (
    barcode,
    employee_id,
    quantity_changed,
    reason,
    adjustment_datetime
)
VALUES
    ('104', 2, -3, 'Expired milk', '2026-11-06 09:00:00'),
    ('106', 2, -1, 'Damaged eggs', '2026-11-06 10:30:00'),
    ('107', 1, -5, 'Missing items', '2026-11-07 11:15:00'),
    ('101', 2, 20, 'Inventory restocking', '2026-11-08 08:00:00'),
    ('105', 1, -2, 'Expired bread', '2026-11-09 14:30:00');

INSERT INTO product_supplier (
    barcode,
    supplier_id,
    latest_supplier_cost
)
VALUES
    ('105', 1, 1.50),
    ('106', 1, 0.80),
    ('103', 1, 2.19),

    ('101', 2, 7.99),
    ('103', 2, 1.99),
    ('109', 2, 5.99),

    ('104', 3, 2.99),
    ('102', 3, 2.49),
    ('106', 3, 0.95),

    ('107', 4, 0.25),
    ('108', 4, 1.50),

    ('110', 5, 15.49),
    ('101', 5, 8.49);