USE grocery_store;


UPDATE product
SET quantity_in_stock = -1
WHERE barcode = '109';

INSERT INTO product_supplier
    VALUES ('101', 2, 8.49);

INSERT INTO receipt (employee_id, transaction_datetime, payment_method)
    VALUES (99, '2026-11-25 12:00:00' , 'Cash');
    

