-- E-commerce portfolio database (OLTP, 3NF)
-- Requires MySQL 8.0.16+ (earlier versions ignore CHECK constraints)

CREATE DATABASE ecommerce_portfolio;
USE ecommerce_portfolio;

-- Region depends on the city, not on the customer, so it lives here (3NF).
CREATE TABLE cities (
    city_id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    city_name VARCHAR(100) NOT NULL,
    region    VARCHAR(100) NOT NULL,

    PRIMARY KEY (city_id),
    CONSTRAINT uq_cities_name_region UNIQUE (city_name, region)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE customers (
    customer_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(254) NOT NULL,
    phone       VARCHAR(30) NULL,
    city_id     INT UNSIGNED NOT NULL,
    is_active   TINYINT NOT NULL DEFAULT 1,

    PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT fk_customers_city
        FOREIGN KEY (city_id) REFERENCES cities (city_id),
    CONSTRAINT chk_customers_is_active CHECK (is_active IN (0, 1))
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE products (
    product_id        INT UNSIGNED NOT NULL AUTO_INCREMENT,
    sku               VARCHAR(50) NOT NULL,
    product_name      VARCHAR(150) NOT NULL,
    category          VARCHAR(100) NOT NULL,
    unit_price        DECIMAL(12, 2) NOT NULL,
    quantity_in_stock INT UNSIGNED NOT NULL DEFAULT 0,

    PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT chk_products_unit_price CHECK (unit_price >= 0)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE orders (
    order_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    customer_id INT UNSIGNED NOT NULL,
    order_date  DATE NOT NULL,
    status      VARCHAR(20) NOT NULL DEFAULT 'pending',

    PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT chk_orders_status
        CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled'))
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Junction table: resolves the many-to-many between orders and products.
-- unit_price is the price at the time of sale, not the current price.
CREATE TABLE order_items (
    order_id   INT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    quantity   INT UNSIGNED NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,

    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT chk_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_items_unit_price CHECK (unit_price >= 0)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- One order can have many payments (split payments).
CREATE TABLE payments (
    payment_id     INT UNSIGNED NOT NULL AUTO_INCREMENT,
    order_id       INT UNSIGNED NOT NULL,
    payment_date   DATE NOT NULL,
    amount         DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,

    PRIMARY KEY (payment_id),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT chk_payments_amount CHECK (amount > 0),
    CONSTRAINT chk_payments_method
        CHECK (payment_method IN ('mada', 'credit_card', 'apple_pay',
                                  'bank_transfer', 'cash_on_delivery'))
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
