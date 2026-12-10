-- CS 5200 Final Project - WangJPriceT
-- Database: ecommerce_site

DROP DATABASE IF EXISTS ecommerce_site;
-- utf8mb4 stores any Unicode character (names, emoji in reviews, etc.).
CREATE DATABASE ecommerce_site CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE ecommerce_site;

-- 1. TABLES  (15 tables, all in 3rd normal form)

-- STORE: the marketplace web site itself.
CREATE TABLE store (
    website_url  VARCHAR(255) PRIMARY KEY,
    store_name   VARCHAR(100) NOT NULL UNIQUE,
    description  TEXT
);

-- RETAILER: a seller that operates on a store.
CREATE TABLE retailer (
    contact_email VARCHAR(255) PRIMARY KEY,
    retailer_name VARCHAR(100) NOT NULL UNIQUE,
    website_url   VARCHAR(255) NOT NULL,
    CONSTRAINT chk_retailer_email CHECK (contact_email LIKE '%_@_%._%'),
    CONSTRAINT fk_retailer_store FOREIGN KEY (website_url)
        REFERENCES store (website_url)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- PRODUCT: a catalog item, independent of who sells it.
CREATE TABLE product (
    product_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category     VARCHAR(50)  NOT NULL,
    brand        VARCHAR(80)  NOT NULL,
    description  TEXT,
    CONSTRAINT uq_product_name_brand UNIQUE (product_name, brand)
);

-- STORE_INVENTORY: one retailer's listing of one product.
CREATE TABLE store_inventory (
    listing_id     INT AUTO_INCREMENT PRIMARY KEY,
    retailer_email VARCHAR(255) NOT NULL,
    product_id     INT NOT NULL,
    price          DECIMAL(10,2) NOT NULL,
    stock_qty      INT NOT NULL DEFAULT 0,
    listing_status ENUM('active','inactive','out_of_stock') NOT NULL DEFAULT 'active',
    CONSTRAINT chk_listing_price CHECK (price > 0),
    CONSTRAINT chk_listing_stock CHECK (stock_qty >= 0),
    CONSTRAINT uq_listing UNIQUE (retailer_email, product_id),
    CONSTRAINT fk_listing_retailer FOREIGN KEY (retailer_email)
        REFERENCES retailer (contact_email)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_listing_product FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
    -- NOTE: sale_item references listings with ON DELETE RESTRICT, so the
    -- cascades above are blocked automatically once a listing has been sold.
);

-- ZIP_CODE: the multi-valued location attribute of an address.
-- Splitting it out removes the transitive dependency zip -> city, state.
CREATE TABLE zip_code (
    zip_code CHAR(5)     PRIMARY KEY,
    city     VARCHAR(80) NOT NULL,
    state    CHAR(2)     NOT NULL,
    CONSTRAINT chk_zip_format   CHECK (zip_code REGEXP '^[0-9]{5}$'),
    CONSTRAINT chk_state_format CHECK (state REGEXP '^[A-Z]{2}$')
);

-- APP_USER: a registered customer.
CREATE TABLE app_user (
    email         VARCHAR(255) PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_user_email CHECK (email LIKE '%_@_%._%')
);

-- ADDRESS: a shipping address that belongs to one customer.
CREATE TABLE address (
    address_id     INT AUTO_INCREMENT PRIMARY KEY,
    user_email     VARCHAR(255) NOT NULL,
    recipient_name VARCHAR(100) NOT NULL,
    street_address VARCHAR(200) NOT NULL,
    zip_code       CHAR(5)      NOT NULL,
    CONSTRAINT fk_address_user FOREIGN KEY (user_email)
        REFERENCES app_user (email)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_address_zip FOREIGN KEY (zip_code)
        REFERENCES zip_code (zip_code)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- CHECKOUT_CART: at most one open cart per customer.
CREATE TABLE checkout_cart (
    cart_id    INT AUTO_INCREMENT PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL UNIQUE,               -- UNIQUE enforces 0..1 cart per user
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_user FOREIGN KEY (user_email)
        REFERENCES app_user (email)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- CART_ITEM: association between a cart and a listing (with quantity).
CREATE TABLE cart_item (
    cart_id    INT NOT NULL,
    listing_id INT NOT NULL,
    quantity   INT NOT NULL DEFAULT 1,
    PRIMARY KEY (cart_id, listing_id),                     -- a listing appears once per cart
    CONSTRAINT chk_cart_qty CHECK (quantity > 0),
    CONSTRAINT fk_cartitem_cart FOREIGN KEY (cart_id)
        REFERENCES checkout_cart (cart_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_cartitem_listing FOREIGN KEY (listing_id)
        REFERENCES store_inventory (listing_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- SALE: an order placed by a customer.
CREATE TABLE sale (
    sale_id      INT AUTO_INCREMENT PRIMARY KEY,
    user_email   VARCHAR(255) NOT NULL,
    address_id   INT          NOT NULL,
    order_date   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status ENUM('pending','completed','cancelled') NOT NULL DEFAULT 'pending',
    CONSTRAINT fk_sale_user FOREIGN KEY (user_email)
        REFERENCES app_user (email)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_sale_address FOREIGN KEY (address_id)
        REFERENCES address (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- SALE_ITEM: association between a sale and a listing.
-- unit_price is the price at purchase time, not a copy of the current price.
CREATE TABLE sale_item (
    sale_id    INT NOT NULL,
    listing_id INT NOT NULL,
    quantity   INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (sale_id, listing_id),
    CONSTRAINT chk_saleitem_qty   CHECK (quantity > 0),
    CONSTRAINT chk_saleitem_price CHECK (unit_price > 0),
    CONSTRAINT fk_saleitem_sale FOREIGN KEY (sale_id)
        REFERENCES sale (sale_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_saleitem_listing FOREIGN KEY (listing_id)
        REFERENCES store_inventory (listing_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT                                 -- sold listings can't be deleted
);

-- PAYMENT: 0..1 payment per sale. amount = what was actually charged.
CREATE TABLE payment (
    payment_id     INT AUTO_INCREMENT PRIMARY KEY,
    sale_id        INT NOT NULL UNIQUE,                    -- UNIQUE enforces 0..1 per sale
    amount         DECIMAL(10,2) NOT NULL,
    payment_status ENUM('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
    paid_at        DATETIME NULL,                          -- NULL until money is captured
    CONSTRAINT chk_payment_amount CHECK (amount >= 0),
    CONSTRAINT fk_payment_sale FOREIGN KEY (sale_id)
        REFERENCES sale (sale_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- DELIVERY: 0..1 shipment per sale.
CREATE TABLE delivery (
    delivery_id     INT AUTO_INCREMENT PRIMARY KEY,
    sale_id         INT NOT NULL UNIQUE,
    carrier         VARCHAR(50) NOT NULL,
    tracking_number VARCHAR(50) NULL UNIQUE,               -- assigned once shipped
    delivery_status ENUM('pending','shipped','delivered') NOT NULL DEFAULT 'pending',
    -- a shipped or delivered package must have a tracking number
    CONSTRAINT chk_delivery_tracking CHECK (delivery_status = 'pending' OR tracking_number IS NOT NULL),
    CONSTRAINT fk_delivery_sale FOREIGN KEY (sale_id)
        REFERENCES sale (sale_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- REVIEW: a customer's rating of a product.
CREATE TABLE review (
    review_id  INT AUTO_INCREMENT PRIMARY KEY,
    user_email VARCHAR(255) NOT NULL,
    product_id INT NOT NULL,
    rating     TINYINT NOT NULL,
    comment    TEXT,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT uq_review UNIQUE (user_email, product_id),  -- one review per customer per product
    CONSTRAINT fk_review_user FOREIGN KEY (user_email)
        REFERENCES app_user (email)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_review_product FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ADMIN: staff who log in to this application. Natural key = username.
CREATE TABLE admin (
    username      VARCHAR(50)  PRIMARY KEY,
    password_hash VARCHAR(255) NOT NULL,
    full_name     VARCHAR(100) NOT NULL,
    position      VARCHAR(50)  NOT NULL DEFAULT 'Administrator',
    created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Secondary indexes for the columns the app searches and filters on.
CREATE INDEX idx_product_category ON product (category);
CREATE INDEX idx_sale_status      ON sale (order_status);
CREATE INDEX idx_sale_date        ON sale (order_date);

-- 2. FUNCTIONS
DELIMITER $$

-- Total value of an order = sum of quantity * price-at-purchase.
CREATE FUNCTION fn_order_total(p_sale_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2);
    SELECT COALESCE(SUM(quantity * unit_price), 0) INTO v_total
      FROM sale_item WHERE sale_id = p_sale_id;
    RETURN v_total;
END$$

-- Average star rating of a product (NULL if it has no reviews).
CREATE FUNCTION fn_product_avg_rating(p_product_id INT)
RETURNS DECIMAL(3,2)
READS SQL DATA
BEGIN
    DECLARE v_avg DECIMAL(3,2);
    SELECT ROUND(AVG(rating), 2) INTO v_avg FROM review WHERE product_id = p_product_id;
    RETURN v_avg;
END$$

-- Number of distinct customers who have bought a listing (used before deletes).
CREATE FUNCTION fn_listing_units_sold(p_listing_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_units INT;
    SELECT COALESCE(SUM(quantity), 0) INTO v_units FROM sale_item WHERE listing_id = p_listing_id;
    RETURN v_units;
END$$

-- 3. TRIGGERS

-- Before a line item is added to an order: check the listing can be sold,
-- check there is enough stock, and lock in the current price if none given.
CREATE TRIGGER trg_sale_item_before_insert
BEFORE INSERT ON sale_item
FOR EACH ROW
BEGIN
    DECLARE v_stock  INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_price  DECIMAL(10,2);
    SELECT stock_qty, listing_status, price INTO v_stock, v_status, v_price
      FROM store_inventory WHERE listing_id = NEW.listing_id;
    IF v_status <> 'active' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing is not active and cannot be sold.';
    END IF;
    IF v_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough stock for this listing.';
    END IF;
    IF NEW.unit_price IS NULL OR NEW.unit_price = 0 THEN
        SET NEW.unit_price = v_price;
    END IF;
END$$

-- After a line item is added: take the units out of stock.
CREATE TRIGGER trg_sale_item_after_insert
AFTER INSERT ON sale_item
FOR EACH ROW
BEGIN
    UPDATE store_inventory
       SET stock_qty = stock_qty - NEW.quantity
     WHERE listing_id = NEW.listing_id;
END$$

-- Keep listing_status consistent with stock: 0 units = out_of_stock,
-- restocked to active again (an 'inactive' listing stays inactive).
CREATE TRIGGER trg_inventory_before_update
BEFORE UPDATE ON store_inventory
FOR EACH ROW
BEGIN
    IF NEW.stock_qty = 0 AND NEW.listing_status = 'active' THEN
        SET NEW.listing_status = 'out_of_stock';
    ELSEIF NEW.stock_qty > 0 AND NEW.listing_status = 'out_of_stock' THEN
        SET NEW.listing_status = 'active';
    END IF;
END$$

-- Orders that are completed or cancelled are final.
CREATE TRIGGER trg_sale_before_update
BEFORE UPDATE ON sale
FOR EACH ROW
BEGIN
    IF OLD.order_status IN ('completed','cancelled') AND NEW.order_status <> OLD.order_status THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Completed or cancelled orders cannot change status.';
    END IF;
END$$

-- When an order is cancelled: put the units back in stock and refund any payment.
CREATE TRIGGER trg_sale_after_update
AFTER UPDATE ON sale
FOR EACH ROW
BEGIN
    IF NEW.order_status = 'cancelled' AND OLD.order_status <> 'cancelled' THEN
        UPDATE store_inventory si
          JOIN sale_item it ON it.listing_id = si.listing_id
           SET si.stock_qty = si.stock_qty + it.quantity
         WHERE it.sale_id = NEW.sale_id;
        UPDATE payment SET payment_status = 'refunded'
         WHERE sale_id = NEW.sale_id AND payment_status = 'completed';
    END IF;
END$$

-- Touch the cart's updated_at whenever its contents change.
CREATE TRIGGER trg_cart_item_after_insert
AFTER INSERT ON cart_item
FOR EACH ROW
BEGIN
    UPDATE checkout_cart SET updated_at = NOW() WHERE cart_id = NEW.cart_id;
END$$

CREATE TRIGGER trg_cart_item_after_update
AFTER UPDATE ON cart_item
FOR EACH ROW
BEGIN
    UPDATE checkout_cart SET updated_at = NOW() WHERE cart_id = NEW.cart_id;
END$$

-- 4. STORED PROCEDURES
--    Every SQL statement the Flask app runs lives here.
--    Errors are raised with SIGNAL SQLSTATE '45000' and a readable message
--    The app shows MESSAGE_TEXT to the admin.

-- Authentication
CREATE PROCEDURE sp_get_admin(IN p_username VARCHAR(50))
BEGIN
    SELECT username, password_hash, full_name, position FROM admin WHERE username = p_username;
END$$

-- Dashboard
CREATE PROCEDURE sp_dashboard_counts()
BEGIN
    SELECT (SELECT COUNT(*) FROM product)                                AS products,
           (SELECT COUNT(*) FROM retailer)                               AS retailers,
           (SELECT COUNT(*) FROM store_inventory)                        AS listings,
           (SELECT COUNT(*) FROM app_user)                               AS customers,
           (SELECT COUNT(*) FROM sale WHERE order_status = 'pending')    AS pending_orders,
           (SELECT COUNT(*) FROM review)                                 AS reviews,
           (SELECT COUNT(*) FROM store_inventory
             WHERE listing_status = 'out_of_stock')                      AS out_of_stock;
END$$

CREATE PROCEDURE sp_list_stores()
BEGIN
    SELECT website_url, store_name FROM store ORDER BY store_name;
END$$

-- Retailers
CREATE PROCEDURE sp_list_retailers()
BEGIN
    SELECT r.contact_email, r.retailer_name, s.store_name,
           COUNT(si.listing_id) AS listings
      FROM retailer r
      JOIN store s ON s.website_url = r.website_url
      LEFT JOIN store_inventory si ON si.retailer_email = r.contact_email
     GROUP BY r.contact_email, r.retailer_name, s.store_name
     ORDER BY r.retailer_name;
END$$

CREATE PROCEDURE sp_get_retailer(IN p_email VARCHAR(255))
BEGIN
    SELECT contact_email, retailer_name, website_url FROM retailer WHERE contact_email = p_email;
END$$

CREATE PROCEDURE sp_add_retailer(IN p_email VARCHAR(255), IN p_name VARCHAR(100),
                                 IN p_website VARCHAR(255))
BEGIN
    -- Translate common constraint errors into friendly messages.
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A retailer with that e-mail or name already exists.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected store does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF TRIM(p_name) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer name is required.';
    END IF;
    INSERT INTO retailer (contact_email, retailer_name, website_url)
    VALUES (LOWER(TRIM(p_email)), TRIM(p_name), p_website);
END$$

-- p_old_email identifies the row; p_new_email may change the key (ON UPDATE CASCADE).
CREATE PROCEDURE sp_update_retailer(IN p_old_email VARCHAR(255), IN p_new_email VARCHAR(255),
                                    IN p_name VARCHAR(100), IN p_website VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another retailer already uses that e-mail or name.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected store does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF NOT EXISTS (SELECT 1 FROM retailer WHERE contact_email = p_old_email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer not found.';
    END IF;
    UPDATE retailer
       SET contact_email = LOWER(TRIM(p_new_email)),
           retailer_name = TRIM(p_name),
           website_url   = p_website
     WHERE contact_email = p_old_email;
END$$

CREATE PROCEDURE sp_delete_retailer(IN p_email VARCHAR(255))
BEGIN
    -- 1451 = parent row still referenced (a listing of theirs was sold).
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this retailer has listings that appear in past orders. Set those listings to inactive instead.';
    DELETE FROM retailer WHERE contact_email = p_email;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer not found.';
    END IF;
END$$

-- Products
CREATE PROCEDURE sp_list_products(IN p_search VARCHAR(100))
BEGIN
    SELECT p.product_id, p.product_name, p.category, p.brand,
           fn_product_avg_rating(p.product_id) AS avg_rating,
           COUNT(si.listing_id)                AS listings
      FROM product p
      LEFT JOIN store_inventory si ON si.product_id = p.product_id
     WHERE p_search IS NULL OR p_search = ''
        OR p.product_name LIKE CONCAT('%', p_search, '%')
        OR p.brand        LIKE CONCAT('%', p_search, '%')
        OR p.category     LIKE CONCAT('%', p_search, '%')
     GROUP BY p.product_id
     ORDER BY p.product_name;
END$$

CREATE PROCEDURE sp_get_product(IN p_id INT)
BEGIN
    SELECT product_id, product_name, category, brand, description FROM product WHERE product_id = p_id;
END$$

CREATE PROCEDURE sp_add_product(IN p_name VARCHAR(150), IN p_category VARCHAR(50),
                                IN p_brand VARCHAR(80), IN p_description TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That product already exists for this brand.';
    IF TRIM(p_name) = '' OR TRIM(p_category) = '' OR TRIM(p_brand) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Name, category and brand are required.';
    END IF;
    INSERT INTO product (product_name, category, brand, description)
    VALUES (TRIM(p_name), TRIM(p_category), TRIM(p_brand), NULLIF(TRIM(p_description), ''));
    SELECT LAST_INSERT_ID() AS product_id;                 -- return the new key to the app
END$$

CREATE PROCEDURE sp_update_product(IN p_id INT, IN p_name VARCHAR(150), IN p_category VARCHAR(50),
                                   IN p_brand VARCHAR(80), IN p_description TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another product already has that name and brand.';
    IF NOT EXISTS (SELECT 1 FROM product WHERE product_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found.';
    END IF;
    IF TRIM(p_name) = '' OR TRIM(p_category) = '' OR TRIM(p_brand) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Name, category and brand are required.';
    END IF;
    UPDATE product
       SET product_name = TRIM(p_name), category = TRIM(p_category),
           brand = TRIM(p_brand), description = NULLIF(TRIM(p_description), '')
     WHERE product_id = p_id;
END$$

CREATE PROCEDURE sp_delete_product(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this product has been sold. Set its listings to inactive instead.';
    DELETE FROM product WHERE product_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found.';
    END IF;
END$$

-- Store inventory
CREATE PROCEDURE sp_list_listings(IN p_search VARCHAR(100))
BEGIN
    SELECT si.listing_id, p.product_name, p.brand, r.retailer_name,
           si.price, si.stock_qty, si.listing_status,
           fn_listing_units_sold(si.listing_id) AS units_sold
      FROM store_inventory si
      JOIN product  p ON p.product_id     = si.product_id
      JOIN retailer r ON r.contact_email  = si.retailer_email
     WHERE p_search IS NULL OR p_search = ''
        OR p.product_name  LIKE CONCAT('%', p_search, '%')
        OR r.retailer_name LIKE CONCAT('%', p_search, '%')
     ORDER BY p.product_name, r.retailer_name;
END$$

CREATE PROCEDURE sp_get_listing(IN p_id INT)
BEGIN
    SELECT listing_id, retailer_email, product_id, price, stock_qty, listing_status
      FROM store_inventory WHERE listing_id = p_id;
END$$

CREATE PROCEDURE sp_add_listing(IN p_retailer VARCHAR(255), IN p_product INT,
                                IN p_price DECIMAL(10,2), IN p_stock INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This retailer already lists that product. Edit the existing listing instead.';
    DECLARE EXIT HANDLER FOR 1452
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Retailer or product does not exist.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Price must be greater than 0 and stock cannot be negative.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid listing status.';
    INSERT INTO store_inventory (retailer_email, product_id, price, stock_qty, listing_status)
    VALUES (p_retailer, p_product, p_price, p_stock,
            IF(p_stock = 0 AND p_status = 'active', 'out_of_stock', p_status));
END$$

CREATE PROCEDURE sp_update_listing(IN p_id INT, IN p_price DECIMAL(10,2), IN p_stock INT,
                                   IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Price must be greater than 0 and stock cannot be negative.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid listing status.';
    IF NOT EXISTS (SELECT 1 FROM store_inventory WHERE listing_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing not found.';
    END IF;
    UPDATE store_inventory
       SET price = p_price, stock_qty = p_stock, listing_status = p_status
     WHERE listing_id = p_id;                              -- trigger fixes status vs stock
END$$

CREATE PROCEDURE sp_delete_listing(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this listing appears in past orders. Set it to inactive instead.';
    DELETE FROM store_inventory WHERE listing_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Listing not found.';
    END IF;
END$$

-- Dropdown helpers for the listing form.
CREATE PROCEDURE sp_retailer_options()
BEGIN
    SELECT contact_email, retailer_name FROM retailer ORDER BY retailer_name;
END$$

CREATE PROCEDURE sp_product_options()
BEGIN
    SELECT product_id, CONCAT(product_name, ' (', brand, ')') AS label FROM product ORDER BY product_name;
END$$

-- Customers
CREATE PROCEDURE sp_list_customers(IN p_search VARCHAR(100))
BEGIN
    SELECT u.email, u.username, u.created_at,
           (SELECT COUNT(*) FROM sale s WHERE s.user_email = u.email) AS orders
      FROM app_user u
     WHERE p_search IS NULL OR p_search = ''
        OR u.email    LIKE CONCAT('%', p_search, '%')
        OR u.username LIKE CONCAT('%', p_search, '%')
     ORDER BY u.username;
END$$

-- Returns four result sets: profile, addresses, cart contents, order history.
CREATE PROCEDURE sp_get_customer(IN p_email VARCHAR(255))
BEGIN
    SELECT email, username, created_at FROM app_user WHERE email = p_email;

    SELECT a.address_id, a.recipient_name, a.street_address, z.city, z.state, a.zip_code
      FROM address a JOIN zip_code z ON z.zip_code = a.zip_code
     WHERE a.user_email = p_email;

    SELECT p.product_name, r.retailer_name, ci.quantity, si.price,
           ci.quantity * si.price AS line_total
      FROM checkout_cart c
      JOIN cart_item ci       ON ci.cart_id     = c.cart_id
      JOIN store_inventory si ON si.listing_id  = ci.listing_id
      JOIN product p          ON p.product_id   = si.product_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE c.user_email = p_email;

    SELECT s.sale_id, s.order_date, s.order_status, fn_order_total(s.sale_id) AS total,
           COALESCE(pay.payment_status, 'none') AS payment_status
      FROM sale s LEFT JOIN payment pay ON pay.sale_id = s.sale_id
     WHERE s.user_email = p_email
     ORDER BY s.order_date DESC;
END$$

CREATE PROCEDURE sp_update_customer(IN p_old_email VARCHAR(255), IN p_new_email VARCHAR(255),
                                    IN p_username VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That e-mail or username is already taken.';
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Please enter a valid e-mail address.';
    IF NOT EXISTS (SELECT 1 FROM app_user WHERE email = p_old_email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Customer not found.';
    END IF;
    IF TRIM(p_username) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Username is required.';
    END IF;
    -- Changing the e-mail (the PK) cascades to address, cart, sale and review.
    UPDATE app_user SET email = LOWER(TRIM(p_new_email)), username = TRIM(p_username)
     WHERE email = p_old_email;
END$$

CREATE PROCEDURE sp_delete_customer(IN p_email VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR 1451
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot delete: this customer has order history that must be kept.';
    DELETE FROM app_user WHERE email = p_email;            -- cascades addresses, cart, reviews
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Customer not found.';
    END IF;
END$$

-- Sales / payments / deliveries
CREATE PROCEDURE sp_list_sales(IN p_status VARCHAR(20))
BEGIN
    SELECT s.sale_id, s.order_date, u.username, s.order_status,
           fn_order_total(s.sale_id)              AS total,
           COALESCE(p.payment_status, 'none')     AS payment_status,
           COALESCE(d.delivery_status, 'none')    AS delivery_status
      FROM sale s
      JOIN app_user u      ON u.email   = s.user_email
      LEFT JOIN payment p  ON p.sale_id = s.sale_id
      LEFT JOIN delivery d ON d.sale_id = s.sale_id
     WHERE p_status IS NULL OR p_status = '' OR s.order_status = p_status
     ORDER BY s.order_date DESC;
END$$

-- Returns two result sets: order header with payment and delivery, and line items.
CREATE PROCEDURE sp_get_sale(IN p_id INT)
BEGIN
    SELECT s.sale_id, s.order_date, s.order_status, u.username, u.email,
           a.recipient_name, a.street_address, z.city, z.state, a.zip_code,
           fn_order_total(s.sale_id) AS total,
           p.amount, p.payment_status, p.paid_at,
           d.carrier, d.tracking_number, d.delivery_status
      FROM sale s
      JOIN app_user u      ON u.email      = s.user_email
      JOIN address a       ON a.address_id = s.address_id
      JOIN zip_code z      ON z.zip_code   = a.zip_code
      LEFT JOIN payment p  ON p.sale_id    = s.sale_id
      LEFT JOIN delivery d ON d.sale_id    = s.sale_id
     WHERE s.sale_id = p_id;

    SELECT pr.product_name, r.retailer_name, it.quantity, it.unit_price,
           it.quantity * it.unit_price AS line_total
      FROM sale_item it
      JOIN store_inventory si ON si.listing_id   = it.listing_id
      JOIN product pr         ON pr.product_id   = si.product_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE it.sale_id = p_id;
END$$

CREATE PROCEDURE sp_update_order_status(IN p_id INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid order status.';
    IF NOT EXISTS (SELECT 1 FROM sale WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order not found.';
    END IF;
    -- An order can only be completed once it has been paid and delivered.
    IF p_status = 'completed' AND NOT EXISTS (
         SELECT 1 FROM payment pay JOIN delivery d ON d.sale_id = pay.sale_id
          WHERE pay.sale_id = p_id AND pay.payment_status = 'completed'
            AND d.delivery_status = 'delivered') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'An order can only be completed after payment is completed and the package is delivered.';
    END IF;
    UPDATE sale SET order_status = p_status WHERE sale_id = p_id;   -- triggers enforce the rest
END$$

CREATE PROCEDURE sp_update_payment_status(IN p_id INT, IN p_status VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid payment status.';
    IF NOT EXISTS (SELECT 1 FROM payment WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This order has no payment record.';
    END IF;
    UPDATE payment
       SET payment_status = p_status,
           paid_at = IF(p_status = 'completed', COALESCE(paid_at, NOW()), paid_at)
     WHERE sale_id = p_id;
END$$

-- Creates the delivery row if it does not exist yet, otherwise updates it.
CREATE PROCEDURE sp_update_delivery(IN p_id INT, IN p_status VARCHAR(20),
                                    IN p_carrier VARCHAR(50), IN p_tracking VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 3819
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A tracking number is required once a package is shipped.';
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'That tracking number is already used by another delivery.';
    DECLARE EXIT HANDLER FOR 1265
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid delivery status.';
    IF NOT EXISTS (SELECT 1 FROM sale WHERE sale_id = p_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order not found.';
    END IF;
    IF (SELECT order_status FROM sale WHERE sale_id = p_id) = 'cancelled' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cancelled orders cannot be shipped.';
    END IF;
    IF TRIM(p_carrier) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Carrier is required.';
    END IF;
    INSERT INTO delivery (sale_id, carrier, tracking_number, delivery_status)
    VALUES (p_id, TRIM(p_carrier), NULLIF(TRIM(p_tracking), ''), p_status)
    ON DUPLICATE KEY UPDATE
        carrier         = VALUES(carrier),
        tracking_number = VALUES(tracking_number),
        delivery_status = VALUES(delivery_status);
END$$

-- Reviews
CREATE PROCEDURE sp_list_reviews(IN p_max_rating INT)
BEGIN
    SELECT rv.review_id, p.product_name, u.username, rv.rating, rv.comment, rv.created_at
      FROM review rv
      JOIN product p  ON p.product_id = rv.product_id
      JOIN app_user u ON u.email      = rv.user_email
     WHERE p_max_rating IS NULL OR rv.rating <= p_max_rating
     ORDER BY rv.created_at DESC;
END$$

CREATE PROCEDURE sp_delete_review(IN p_id INT)
BEGIN
    DELETE FROM review WHERE review_id = p_id;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Review not found.';
    END IF;
END$$

-- Analytics (bonus) 
-- Revenue per retailer from completed orders.
CREATE PROCEDURE sp_report_revenue_by_retailer()
BEGIN
    SELECT r.retailer_name,
           COUNT(DISTINCT s.sale_id)          AS orders,
           SUM(it.quantity)                   AS units,
           SUM(it.quantity * it.unit_price)   AS revenue
      FROM sale s
      JOIN sale_item it       ON it.sale_id      = s.sale_id
      JOIN store_inventory si ON si.listing_id   = it.listing_id
      JOIN retailer r         ON r.contact_email = si.retailer_email
     WHERE s.order_status = 'completed'
     GROUP BY r.retailer_name
     ORDER BY revenue DESC;
END$$

-- Monthly order count and revenue for completed orders.
CREATE PROCEDURE sp_report_monthly_sales()
BEGIN
    SELECT DATE_FORMAT(s.order_date, '%Y-%m')  AS month,
           COUNT(DISTINCT s.sale_id)            AS orders,
           SUM(it.quantity * it.unit_price)     AS revenue
      FROM sale s JOIN sale_item it ON it.sale_id = s.sale_id
     WHERE s.order_status = 'completed'
     GROUP BY month
     ORDER BY month;
END$$

-- Average rating and units sold per category.
CREATE PROCEDURE sp_report_category_summary()
BEGIN
    SELECT p.category,
           COUNT(DISTINCT p.product_id)                                   AS products,
           ROUND(AVG(rv.rating), 2)                                       AS avg_rating,
           (SELECT COALESCE(SUM(it.quantity), 0)
              FROM sale_item it
              JOIN store_inventory si ON si.listing_id = it.listing_id
              JOIN product p2 ON p2.product_id = si.product_id
              JOIN sale s ON s.sale_id = it.sale_id
             WHERE p2.category = p.category AND s.order_status <> 'cancelled') AS units_sold
      FROM product p
      LEFT JOIN review rv ON rv.product_id = p.product_id
     GROUP BY p.category
     ORDER BY units_sold DESC;
END$$

-- Products whose cheapest listing is low on stock but that sell well.
CREATE PROCEDURE sp_report_restock_alerts(IN p_threshold INT)
BEGIN
    SELECT p.product_name, r.retailer_name, si.stock_qty,
           fn_listing_units_sold(si.listing_id) AS units_sold
      FROM store_inventory si
      JOIN product p  ON p.product_id     = si.product_id
      JOIN retailer r ON r.contact_email  = si.retailer_email
     WHERE si.stock_qty <= p_threshold AND si.listing_status <> 'inactive'
     ORDER BY units_sold DESC, si.stock_qty
     LIMIT 25;
END$$

-- 5. EVENTS  (require event_scheduler = ON)

-- Daily: delete carts nobody has touched for 30 days (cart_item cascades).
CREATE EVENT ev_purge_stale_carts
ON SCHEDULE EVERY 1 DAY STARTS (CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 2 HOUR)
DO
    DELETE FROM checkout_cart WHERE updated_at < NOW() - INTERVAL 30 DAY$$

-- Cancels orders that have sat unpaid for 14 days.
-- IDs are collected into a temp table first. The cancel trigger writes to
-- payment, and MySQL forbids a trigger writing a table its statement reads.
CREATE PROCEDURE sp_cancel_unpaid_orders()
BEGIN
    DROP TEMPORARY TABLE IF EXISTS tmp_stale_orders;
    CREATE TEMPORARY TABLE tmp_stale_orders AS
        SELECT s.sale_id
          FROM sale s LEFT JOIN payment p ON p.sale_id = s.sale_id
         WHERE s.order_status = 'pending'
           AND s.order_date < NOW() - INTERVAL 14 DAY
           AND (p.payment_id IS NULL OR p.payment_status IN ('pending','failed'));
    UPDATE sale SET order_status = 'cancelled'
     WHERE sale_id IN (SELECT sale_id FROM tmp_stale_orders);   -- trigger restocks
    DROP TEMPORARY TABLE tmp_stale_orders;
END$$

-- Daily: run the cleanup above.
CREATE EVENT ev_cancel_unpaid_orders
ON SCHEDULE EVERY 1 DAY STARTS (CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 3 HOUR)
DO
    CALL sp_cancel_unpaid_orders()$$

DELIMITER ;
