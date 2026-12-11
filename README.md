# CS 5200 Final Project: ShopSphere Admin

Group WangJPriceT

> **Status:** preliminary outline of the final report. Each section lists what is already built; items marked **TODO** still need to be written.

## Repository Contents

| Path | What it is |
| --- | --- |
| `database/WangJPriceT_dump.sql` | Self-contained MySQL dump: schema, data, functions, procedures, triggers and events |
| `database/schema.sql` | Schema and database programming objects only (drops and recreates `ecommerce_site`) |
| `database/seed.sql` | Sample data, loaded after `schema.sql` |
| `database/generate_seed.py` | Script that generates `seed.sql` (fixed random seed, so the data is always the same) |
| `app/` | Flask web application for the store administrator |

## 1. Project Overview

- **Data domain:** ShopSphere, an online marketplace. Retailers list products, customers fill carts and place orders, and each order has a payment, a delivery and optional product reviews.
- **User of the application:** a store administrator, who manages the catalog, retailers, listings, customers, orders and reviews, and reads sales reports.
- TODO: team members and who did what.

## 2. README: Building and Running the Project

### Software

| Software | Version used | Download |
| --- | --- | --- |
| MySQL Community Server | 9.7 (the dump was produced by 8.0.46) | https://dev.mysql.com/downloads/mysql/ |
| MySQL Workbench | TODO | https://dev.mysql.com/downloads/workbench/ |
| Python | 3.12 | https://www.python.org/downloads/ |
| Flask, mysql-connector-python | see `app/requirements.txt` | installed with pip |

Bootstrap 5.3 and Chart.js 4 load from a CDN, so they need no install.

### Steps

1. Install MySQL Server. On macOS the default install directory is `/usr/local/mysql`.
2. Load the database:
   ```bash
   mysql -u root -p < database/WangJPriceT_dump.sql
   ```
3. Optional: run `SET GLOBAL event_scheduler = ON;` to enable the two daily events. The sample data's "today" is 2026-11-30.
4. Create a virtual environment and install the packages:
   ```bash
   cd app
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```
5. Set the database password: `export DB_PASSWORD=<your MySQL root password>`. `DB_HOST`, `DB_USER` and `SECRET_KEY` are optional.
6. Start the app with `flask --app app run --debug` and open http://127.0.0.1:5000.
7. Log in with a demo admin account created by `database/generate_seed.py` (for example, username `admin`).

- TODO: Windows equivalents of the commands.

## 3. Technical Specifications

- **Host language:** Python 3.12
- **Web framework:** Flask 3.1, with Jinja2 templates and Werkzeug password hashing
- **Database driver:** mysql-connector-python. Every SQL statement runs as a stored procedure through `cursor.callproc`; the Python code contains no SQL.
- **DBMS:** MySQL 8.0 or later
- **Front end:** HTML with Bootstrap 5, Chart.js 4 for charts, and a small JavaScript file (`app/static/sort.js`) for sortable table columns
- **Tools:** MySQL Workbench, PyCharm
- **Architecture:** browser → Flask routes (`app/app.py`) → `call_proc()` (`app/db.py`) → stored procedures → tables and triggers

## 4. Conceptual Design

- TODO: insert the UML class diagram.
- 12 classes, 2 association classes (CartItem, SaleItem), and their relationships:
  - Store 1 — * Retailer
  - Retailer 1 — * Listing (`store_inventory`) * — 1 Product
  - Customer (`app_user`) 1 — * Address * — 1 ZipCode
  - Customer 1 — 0..1 Cart; Cart 1 — * CartItem * — 1 Listing
  - Customer 1 — * Sale; Sale * — 1 Address; Sale 1 — * SaleItem * — 1 Listing
  - Sale 1 — 0..1 Payment; Sale 1 — 0..1 Delivery
  - Customer 1 — * Review * — 1 Product (at most one review per customer per product)
  - Admin stands alone; it holds the application's logins.

## 5. Logical Design

- TODO: insert the EER diagram reverse-engineered in MySQL Workbench.
- Every foreign key uses `ON UPDATE CASCADE`. The `ON DELETE` action is listed per key.

| Table | Primary key | Foreign keys (ON DELETE) | Other constraints |
| --- | --- | --- | --- |
| store | website_url | — | store_name UNIQUE |
| retailer | contact_email | website_url → store (RESTRICT) | retailer_name UNIQUE; e-mail format CHECK |
| product | product_id | — | UNIQUE (product_name, brand); index on category |
| store_inventory | listing_id | retailer_email → retailer (CASCADE); product_id → product (CASCADE) | UNIQUE (retailer, product); price > 0; stock ≥ 0; status ENUM |
| zip_code | zip_code | — | 5-digit and 2-letter state CHECKs |
| app_user | email | — | username UNIQUE; e-mail format CHECK |
| address | address_id | user_email → app_user (CASCADE); zip_code → zip_code (RESTRICT) | — |
| checkout_cart | cart_id | user_email → app_user (CASCADE) | user_email UNIQUE (one cart per customer) |
| cart_item | (cart_id, listing_id) | cart → checkout_cart (CASCADE); listing → store_inventory (CASCADE) | quantity > 0 |
| sale | sale_id | user_email → app_user (RESTRICT); address_id → address (RESTRICT) | status ENUM; indexes on status and date |
| sale_item | (sale_id, listing_id) | sale → sale (CASCADE); listing → store_inventory (RESTRICT) | quantity > 0; unit_price > 0 |
| payment | payment_id | sale_id → sale (CASCADE), UNIQUE | amount ≥ 0; status ENUM |
| delivery | delivery_id | sale_id → sale (CASCADE), UNIQUE | tracking_number UNIQUE; shipped needs a tracking number |
| review | review_id | user_email → app_user (CASCADE); product_id → product (CASCADE) | rating 1–5; UNIQUE (user, product) |
| admin | username | — | position DEFAULT 'Administrator' |

- 3NF notes:
  - `zip_code` is its own table, which removes the transitive dependency zip → city, state.
  - `sale_item.unit_price` is the price at purchase time, not a copy of the current listing price.
  - An order's total is computed by `fn_order_total`, not stored.
- TODO: expand the normalization discussion.

## 6. Database Programming Objects

- **Functions (3):** `fn_order_total`, `fn_product_avg_rating`, `fn_listing_units_sold`
- **Triggers (7):**
  - Before a sale item is inserted: check that the listing is active and has enough stock, and lock in the price
  - After a sale item is inserted: subtract the units from stock
  - Before a listing is updated: stock 0 sets it to out_of_stock; restocking sets it back to active
  - Before a sale is updated: completed and cancelled orders cannot change status
  - After a sale is cancelled: return the units to stock and refund a completed payment
  - After a cart item is inserted or updated (2 triggers): touch the cart's `updated_at`
- **Stored procedures (36):** login (1), dashboard and dropdown options (4), retailers (5), products (5), listings (5), customers (4), orders, payments and deliveries (5), reviews (2), reports (4), maintenance (1)
- **Events (2):** purge carts untouched for 30 days; cancel orders left unpaid for 14 days
- **Error handling, in layers:**
  1. Database: NOT NULL, UNIQUE, CHECK and foreign-key constraints. Procedures turn MySQL errors 1062, 1451, 1452, 3819 and 1265 into readable messages with `DECLARE EXIT HANDLER` and `SIGNAL SQLSTATE '45000'`; triggers signal business-rule violations.
  2. `db.call_proc()`: catches `mysql.connector.Error`, rolls back, and raises `DBError` with the procedure's message, or a plain message when the database cannot be reached.
  3. Routes: catch `DBError` and `ValueError` and show the message as a flash alert. Python checks numbers and dropdown values; HTML forms use `required`, `maxlength` and input types.
  4. Error pages for 404, 405 and 500, plus a handler for any `DBError` a route does not catch.

## 7. User Flow

All list tables can be sorted by clicking a column header.

| Page | URL | What the administrator does | CRUD | Stored procedures |
| --- | --- | --- | --- | --- |
| Login | `/login` | Log in and out | R | sp_get_admin |
| Dashboard | `/` | See counts of products, retailers, listings, customers, pending orders, reviews, out-of-stock listings | R | sp_dashboard_counts |
| Products | `/products` | Search; create, edit and delete products | C R U D | sp_list_products, sp_get_product, sp_add_product, sp_update_product, sp_delete_product |
| Retailers | `/retailers` | Create, edit (including the e-mail key) and delete retailers | C R U D | sp_list_retailers, sp_get_retailer, sp_add_retailer, sp_update_retailer, sp_delete_retailer, sp_list_stores |
| Listings | `/listings` | Search; create listings, edit price, stock and status, delete | C R U D | sp_list_listings, sp_get_listing, sp_add_listing, sp_update_listing, sp_delete_listing, sp_retailer_options, sp_product_options |
| Customers | `/customers` | Search; view profile, addresses, cart and orders; edit; delete | R U D | sp_list_customers, sp_get_customer, sp_update_customer, sp_delete_customer |
| Orders | `/orders` | Filter by status; view an order; update order status, payment status and delivery | C R U | sp_list_sales, sp_get_sale, sp_update_order_status, sp_update_payment_status, sp_update_delivery |
| Reviews | `/reviews` | Filter by maximum rating; delete reviews | R D | sp_list_reviews, sp_delete_review |
| Reports | `/reports` | Monthly sales chart, revenue by retailer chart, category summary, restock alerts with a threshold | R | 4 report procedures |

CRUD coverage by table:

| Operation | Tables |
| --- | --- |
| Create | product, retailer, store_inventory, delivery |
| Read | all 15 tables |
| Update | product, retailer, store_inventory, app_user, sale, payment, delivery |
| Delete | product, retailer, store_inventory, app_user, review (plus cascades) |

- TODO: add screenshots of the main pages.

## 8. Lessons Learned

- **Technical expertise gained:** TODO
- **Insights (time management, data domain):** TODO
- **Alternative designs considered:** TODO
- **Code not working / known issues:**
  - `sp_update_retailer` does not reject an empty retailer name; the Flask route checks it instead.
  - The sample data's dates are fixed at 2026-11-30. With the event scheduler on, unpaid pending orders are cancelled after 14 days and carts are purged after 30 days.
  - TODO: anything else found during testing.

## 9. Future Work

- **Planned uses of the database:** TODO
- **Areas for added functionality:**
  - A customer role: browse products, manage the cart, and check out through one transaction that turns a cart into an order
  - A retailer role that manages only its own listings
  - Creating customers and addresses from the admin pages
  - More complex analytics, such as month-over-month growth with window functions
  - TODO: refine this list
