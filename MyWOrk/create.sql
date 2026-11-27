CREATE DATABASE grocery_store;

USE grocery_store;

CREATE TABLE product (
    barcode VARCHAR(30) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL,
    weighted_avg_cost DECIMAL(10,4) NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    low_stock_threshold INT NOT NULL DEFAULT 0,

    CONSTRAINT chk_selling_price CHECK (selling_price >= 0),
    CONSTRAINT chk_weighted_avg_cost CHECK (weighted_avg_cost >= 0),
    CONSTRAINT chk_quantity_in_stock CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_low_stock_threshold CHECK (low_stock_threshold >= 0)
);

CREATE TABLE employee (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    hiring_date DATE NOT NULL,
    employee_role ENUM('Owner','Manager','Cashier') NOT NULL
);

CREATE TABLE receipt (
    receipt_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    transaction_datetime DATETIME NOT NULL,
    payment_method ENUM('Cash','Card','Other') NOT NULL,

    CONSTRAINT fk_receipt_employee
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);

CREATE TABLE receipt_item (
    receipt_id INT NOT NULL,
    barcode VARCHAR(30) NOT NULL,
    quantity_purchased INT NOT NULL,
    selling_price_at_sale DECIMAL(10, 2) NOT NULL,
    unit_cost_at_sale DECIMAL(10, 4) NOT NULL,

    PRIMARY KEY (receipt_id, barcode),

    CONSTRAINT fk_receipt_item_receipt
        FOREIGN KEY (receipt_id)
        REFERENCES receipt(receipt_id),

    CONSTRAINT fk_receipt_item_product
        FOREIGN KEY (barcode)
        REFERENCES product(barcode),

    CONSTRAINT  chk_quantity_purchased CHECK (quantity_purchased > 0),
    CONSTRAINT  chk_selling_price_at_sale CHECK (selling_price_at_sale >= 0),
    CONSTRAINT  chk_unit_cost_at_sale CHECK (unit_cost_at_sale >= 0)
);

CREATE TABLE inventory_adjustment (
    adjustment_id INT PRIMARY KEY AUTO_INCREMENT,
    barcode VARCHAR(30) NOT NULL,
    employee_id INT NOT NULL,
    quantity_changed INT NOT NULL,
    reason VARCHAR(100) NOT NULL,
    adjustment_datetime DATETIME NOT NULL,


    CONSTRAINT fk_inventory_adjustment_employee
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id),

    CONSTRAINT fk_inventory_adjustment_product
        FOREIGN KEY (barcode)
        REFERENCES product(barcode),

    CONSTRAINT chk_quantity_changed CHECK (quantity_changed <> 0)
);

CREATE TABLE supplier (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(25) NOT NULL,
    supplier_address VARCHAR(255)
);

CREATE TABLE product_supplier (
    barcode VARCHAR(30) NOT NULL,
    supplier_id INT NOT NULL,
    latest_supplier_cost DECIMAL(10, 2),

    PRIMARY KEY (barcode, supplier_id),

    CONSTRAINT fk_product_supplier_product
        FOREIGN KEY (barcode)
        REFERENCES product(barcode),

    CONSTRAINT fk_product_supplier_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES supplier(supplier_id),

    CONSTRAINT chk_latest_supplier_cost CHECK (latest_supplier_cost >=0 )
);