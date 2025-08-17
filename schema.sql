
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (name, email, phone) VALUES
('Alice Johnson', 'alice@example.com', '9876543210'),
('Bob Singh', 'bob@example.com', '9123456789'),
('Charlie Patel', 'charlie@example.com', '9988776655');

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    category VARCHAR(50),
    base_price DECIMAL(10,2) NOT NULL,
    active BOOLEAN DEFAULT TRUE
);

INSERT INTO products (name, sku, category, base_price) VALUES
('Laptop Pro 14"', 'LAP123', 'Electronics', 75000.00),
('Wireless Mouse', 'MOU456', 'Accessories', 1200.00),
('Office Chair', 'CHA789', 'Furniture', 8500.00);

CREATE TABLE payment_methods (
    id INT AUTO_INCREMENT PRIMARY KEY,
    method_name VARCHAR(50) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE
);

INSERT INTO payment_methods (method_name) VALUES
('Cash'), ('Credit Card'), ('UPI');

CREATE TABLE sales_channels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    channel_name VARCHAR(50) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE
);

INSERT INTO sales_channels (channel_name) VALUES
('In-Store'), ('Website'), ('Marketplace');

CREATE TABLE sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method_id INT NOT NULL,
    sales_channel_id INT NOT NULL,
    total_amount DECIMAL(12,2) DEFAULT 0.00,

    CONSTRAINT fk_sales_customer FOREIGN KEY (customer_id) 
        REFERENCES customers(id),
    CONSTRAINT fk_sales_payment FOREIGN KEY (payment_method_id) 
        REFERENCES payment_methods(id),
    CONSTRAINT fk_sales_channel FOREIGN KEY (sales_channel_id) 
        REFERENCES sales_channels(id)
);

INSERT INTO sales (customer_id, sale_date, payment_method_id, sales_channel_id, total_amount) VALUES
(1, '2025-08-01 10:30:00', 2, 2, 76200.00),  
(2, '2025-08-02 15:00:00', 1, 1, 8500.00),   
(3, '2025-08-05 18:45:00', 3, 3, 1200.00);   

CREATE TABLE sale_line_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    line_total DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_lineitem_sale FOREIGN KEY (sale_id) 
        REFERENCES sales(id) ON DELETE CASCADE,
    CONSTRAINT fk_lineitem_product FOREIGN KEY (product_id) 
        REFERENCES products(id)
);

INSERT INTO sale_line_items (sale_id, product_id, quantity, unit_price, line_total) VALUES
(1, 1, 1, 75000.00, 75000.00),  
(1, 2, 1, 1200.00, 1200.00),    
(2, 3, 1, 8500.00, 8500.00),    
(3, 2, 1, 1200.00, 1200.00);   
