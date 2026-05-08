create database ecom_leakage
character set utf8mb4
collate utf8mb4_unicode_ci;

Use ecom_leakage;

Select database();

Create table customers (
	customer_id varchar(50) primary key,
    customer_unique_id varchar(50) Not null,
    customer_zip_code_prefix int,
    customer_city varchar(100),
    customer_state varchar(2),
    Index idx_customer_unique_id (customer_unique_id)
);

create Table sellers (
	seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state CHAR(2)
);

CREATE TABLE products (
	product_id VARCHAR(50) PRIMARY KEY,
    
    product_category_name VARCHAR(100),
    
    product_name_length INT,
    
    product_description_length INT,
    
    product_photos_qty INT,
    
    product_weight_g INT,
    
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT,
    
    INDEX idx_product_category (product_category_name)
    
);

CREATE TABLE orders (
    
    order_id VARCHAR(50) PRIMARY KEY,
    
    customer_id VARCHAR(50) NOT NULL,
    
    order_status VARCHAR(20),
    
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    
    INDEX idx_order_status (order_status),
    INDEX idx_purchase_timestamp (order_purchase_timestamp),
    INDEX idx_customer_id (customer_id)
    
);

CREATE TABLE order_items (
    
    order_id VARCHAR(50) NOT NULL,
    
    order_item_id INT NOT NULL,
    
    product_id VARCHAR(50) NOT NULL,
    
    seller_id VARCHAR(50) NOT NULL,
    
    shipping_limit_date DATETIME,
    
    price DECIMAL(12,2),
    
    freight_value DECIMAL(12,2),
    
    PRIMARY KEY (order_id, order_item_id),
    
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    
    CONSTRAINT fk_items_seller
        FOREIGN KEY (seller_id)
        REFERENCES sellers(seller_id),
    
    INDEX idx_product_id (product_id),
    INDEX idx_seller_id (seller_id)
    
);

