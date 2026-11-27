USE grocery_store;

START TRANSACTION;

SELECT * FROM product
WHERE barcode ='101'
FOR UPDATE;

SELECT * FROM product_supplier
WHERE barcode ='101' AND supplier_id = 2
FOR UPDATE;

UPDATE product
SET weighted_avg_cost = 
((weighted_avg_cost * quantity_in_stock) + (20 * 9)) / (quantity_in_stock + 20),
quantity_in_stock = quantity_in_stock + 20
WHERE barcode = '101';

UPDATE product_supplier
SET latest_supplier_cost = 9
WHERE barcode = '101' AND supplier_id = 2;

INSERT INTO inventory_adjustment (barcode, employee_id, quantity_changed, reason, adjustment_datetime)
VALUES ('101', 2, 20, 'inventory restocking', NOW());

SELECT * FROM product
WHERE barcode ='101';

SELECT * FROM product_supplier
WHERE barcode ='101' AND supplier_id = 2;

SELECT * FROM inventory_adjustment
WHERE barcode = '101';

COMMIT;

START TRANSACTION

SELECT * FROM product
WHERE barcode = '101' OR barcode = '102'
FOR UPDATE;

INSERT INTO receipt (employee_id, transaction_datetime, payment_method)
VALUES (3, NOW(), 'Card');

SELECT * FROM receipt
WHERE receipt_id = LAST_INSERT_ID();
SET @new_receipt_id = LAST_INSERT_ID();

SELECT @new_receipt_id;

INSERT INTO receipt_item
VALUES (@new_receipt_id, '101', 3, 10.99, 8.2786),
       (@new_receipt_id, '102', 2, 4.99, 2.49);

UPDATE product
SET quantity_in_stock = quantity_in_stock - 3
WHERE barcode = '101';

UPDATE product
SET quantity_in_stock = quantity_in_stock - 2
WHERE barcode = '102';

SELECT * FROM receipt
WHERE receipt_id = @new_receipt_id;

SELECT * FROM receipt_item
WHERE receipt_id = @new_receipt_id;

SELECT * FROM product
WHERE barcode = '101' OR barcode = '102';

COMMIT;

START TRANSACTION;

SELECT * FROM product
WHERE barcode ='104'
FOR UPDATE;

UPDATE product
SET quantity_in_stock = quantity_in_stock - 5
WHERE barcode = '104';

INSERT INTO inventory_adjustment (barcode, employee_id, quantity_changed, reason, adjustment_datetime)
VALUES ('104', 2, -5, 'Expired milk', NOW());

SELECT * FROM product
WHERE barcode = '104';

SELECT * FROM inventory_adjustment
WHERE barcode = '104';

COMMIT;