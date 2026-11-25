SELECT barcode, product_name, quantity_in_stock, low_stock_threshold FROM product
WHERE quantity_in_stock <= low_stock_threshold
ORDER BY quantity_in_stock;

SELECT receipt.receipt_id, employee.employee_name, receipt.transaction_datetime, receipt.payment_method
From employee
INNER JOIN receipt
ON receipt.employee_id = employee.employee_id;


SELECT employee.employee_id, employee.employee_name, employee.employee_role, receipt.receipt_id, receipt.transaction_datetime
From employee
LEFT JOIN receipt
ON receipt.employee_id = employee.employee_id;

SELECT SUM(quantity_purchased * selling_price_at_sale) AS total_sales_revenue
FROM receipt_item;

SELECT SUM((selling_price_at_sale - unit_cost_at_sale) * quantity_purchased) AS estimated_gross_profit
FROM receipt_item;

INSERT INTO product
    VALUES ('111', 'Orange Juice', 5.99, 3.49, 30, 10);

UPDATE product
SET quantity_in_stock = quantity_in_stock + 20
WHERE barcode = '111';

DELETE FROM product
WHERE barcode = '111';

