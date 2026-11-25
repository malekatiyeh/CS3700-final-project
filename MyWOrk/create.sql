CREATE DATABASE grocery_store;

USE grocery_store;

CREATE TABLE product (
    barcode VARCHAR(30) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL,
    weighted_avg_cost DECIMAL(12, 4) NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    low_stock_threshold INT NOT NULL DEFAULT 0,

    CONSTRAINT chk_selling_price CHECK (selling_price >= 0),
    CONSTRAINT chk_weighted_avg_cost CHECK (weighted_avg_cost >= 0),
    CONSTRAINT chk_quantity_in_stock CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_low_stock_threshold CHECK (low_stock_threshold >= 0)
);