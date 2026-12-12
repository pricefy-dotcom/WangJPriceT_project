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
| `docs/` | Diagrams from the final report: UML class diagram, EER diagram and user-flow activity diagram |

## 1. Project Overview

- **Data domain:** ShopSphere, an online marketplace. Retailers list products, customers fill carts and place orders, and each order has a payment, a delivery and optional product reviews.
- **User of the application:** a store administrator, who manages the catalog, retailers, listings, customers, orders and reviews, and reads sales reports.
- **Motivation:** a single purchase touches a customer, an address, a retailer's listing, a payment and a delivery, and each of these must stay consistent with the others. We wanted to see how these pieces fit together on a smaller scale, with over 1,600 rows of sample data across 15 tables.
- **Team members:**
  - Jingcheng Wang: front end (Flask), video recording and report writing
  - Tyler Price: back end (MySQL Workbench), video recording and report writing

## 2. README: Building and Running the Project

### Software

| Software | Version used | Download |
| --- | --- | --- |
| MySQL Community Server | 9.7 (the dump was produced by 8.0.46) | https://dev.mysql.com/downloads/mysql/ |
| MySQL Workbench | 8.0.47 | https://dev.mysql.com/downloads/workbench/ |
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

### Windows

The steps are the same as above; only the commands differ. Run them in PowerShell from the project folder.

1. Load the database in MySQL Workbench: **Server → Data Import**, select **Import from Self-Contained File**, choose `database/WangJPriceT_dump.sql`, and click **Start Import**. Refresh the Schemas panel; `ecommerce_site` should appear with 15 tables. (This also works on macOS.)
2. Create a virtual environment and install the packages:
   ```powershell
   cd app
   python -m venv .venv
   .venv\Scripts\Activate.ps1
   pip install -r requirements.txt
   ```
3. Set the database password: `$env:DB_PASSWORD = "<your MySQL root password>"`
4. Start the app with `flask --app app run --debug` and open http://127.0.0.1:5000.

## 3. Technical Specifications

- **Host language:** Python 3.12
- **Web framework:** Flask 3.1, with Jinja2 templates and Werkzeug password hashing
- **Database driver:** mysql-connector-python. Every SQL statement runs as a stored procedure through `cursor.callproc`; the Python code contains no SQL.
- **DBMS:** MySQL 8.0 or later
- **Front end:** HTML with Bootstrap 5, Chart.js 4 for charts, and a small JavaScript file (`app/static/sort.js`) for sortable table columns
- **Tools:** MySQL Workbench, PyCharm
- **Versions tested:** Flask 3.1.3, Jinja2 3.1.6, Werkzeug 3.1.9, mysql-connector-python 26.10.0, Bootstrap 5.3.3, Chart.js 4
- **Code editors and version control:** VS Code, PyCharm, GitHub
- **Architecture:** browser → Flask routes (`app/app.py`) → `call_proc()` (`app/db.py`) → stored procedures → tables and triggers

## 4. Conceptual Design

![UML class diagram](docs/uml_class_diagram.png)

- Each class has a single primary key. A natural key is used wherever an existing attribute is guaranteed to be unique, such as `website_url`, `contact_email`, `email` and `username`.
- An address's zip code, city and state are modeled as a multi-valued `location` attribute.
- Status values: listings are active, inactive or out_of_stock; orders are pending, completed or cancelled; payments are pending, completed, failed or refunded; deliveries are pending, shipped or delivered, with a tracking number required once shipped. ENUM types, CHECK constraints and triggers enforce these rules.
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

![EER diagram reverse-engineered in MySQL Workbench](docs/eer_diagram.png)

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
- From conceptual to logical design: the 12 classes and 2 association classes map to 15 tables. The multi-valued `location` attribute became the `zip_code` table, and the association classes CartItem and SaleItem became the `cart_item` and `sale_item` tables, each with a composite primary key.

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

The activity diagram shows the administrator's path through the application. The table below lists what the administrator does on each page.

![User-flow activity diagram](docs/user_flow_activity_diagram.png)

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

- **Technical expertise gained:** applying the design feedback from the instructor's comments; choosing foreign key actions; turning the multi-valued location attribute into a `zip_code` table to reach 3NF; and building a CRUD front end in Flask connected to the MySQL database.
- **Insights (time management, data domain):**
  - How many parts of an application like this touch one another: a single purchase involves a customer, an address, a listing, a payment and a delivery.
  - During front-end testing, searching or filtering on a single column was not very intuitive, so we made table columns sortable by clicking the header: text sorts alphabetically, numbers by value and dates in time order, each ascending or descending.
- **Alternative designs considered:**
  - Including a country in addresses.
  - Soft deletes instead of blocking deletes with `RESTRICT`.
  - A dashboard for data analysis and result filtering, to help administrators follow inventory and sales performance.
- **Code not working / known issues:**
  - `sp_update_retailer` does not reject an empty retailer name; the Flask route checks it instead.
  - The sample data's dates are fixed at 2026-11-30. With the event scheduler on, unpaid pending orders are cancelled after 14 days and carts are purged after 30 days.
  - Fixed during testing: the create and edit forms failed with `TemplateNotFound` because `app.py` rendered `products/detail.html` and similar names, while the form templates are named `form.html`. Correcting seven lines in `app.py` resolved it.

## 9. Future Work

- **Planned uses of the database:**
  - A customer-facing storefront on the same database
  - Analyzing the sales data with machine learning models such as linear regression or SVM
- **Areas for added functionality:**
  - A customer role: browse products, manage the cart, and check out through one transaction that turns a cart into an order
  - A retailer role that manages only its own listings
  - Creating customers and addresses from the admin pages
  - More complex analytics, such as month-over-month growth with window functions
  - Role-based access to the application
  - An audit log table recording which admin changed what and when
  - An AI agent workflow in the front end that helps users retrieve and modify information automatically
