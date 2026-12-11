import os
from functools import wraps
from flask import Flask, render_template, request, redirect, url_for, flash, session
from werkzeug.security import check_password_hash
from db import call_proc, close_conn, DBError
from decimal import Decimal, InvalidOperation

app = Flask(__name__)
app.secret_key = os.environ.get("SECRET_KEY", "dev-only-change-me")
app.teardown_appcontext(close_conn)

def login_required(view):
    @wraps(view)
    def wrapped(*args, **kwargs):
        if "admin" not in session:
            return redirect(url_for("login"))
        return view(*args, **kwargs)
    return wrapped

@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        try:
            rows = call_proc("sp_get_admin", [request.form.get("username", "").strip()])[0]
        except DBError as e:
            flash(str(e), "danger")
            return render_template("login.html")
        if rows and check_password_hash(rows[0]["password_hash"], request.form.get("password", "")):
            session["admin"], session["admin_name"] = rows[0]["username"], rows[0]["full_name"]
            return redirect(url_for("dashboard"))
        flash("Invalid username or password.", "danger")
    return render_template("login.html")

@app.route("/logout")
def logout():
    session.clear()
    return redirect(url_for("login"))

@app.route("/")
@login_required
def dashboard():
    counts = call_proc("sp_dashboard_counts")[0][0]
    return render_template("dashboard.html", c=counts)

@app.route("/products")
@login_required
def products():
    q = request.args.get("q", "").strip()
    try:
        rows = call_proc("sp_list_products", [q])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("products/list.html", products=rows, q=q)

def product_args(f):
    return [f.get("product_name", ""), f.get("category", ""), f.get("brand", ""), f.get("description", "")]

@app.route("/products/new", methods=["GET", "POST"])
@login_required
def product_new():
    if request.method == "POST":
        try:
            new_id = call_proc("sp_add_product", product_args(request.form), commit=True)[0][0]["product_id"]
            flash(f"Product #{new_id} created.", "success")
            return redirect(url_for("products"))
        except DBError as e:
            flash(str(e), "danger")          # e.g. "That product already exists for this brand."
    return render_template("products/detail.html", product=request.form)

@app.route("/products/<int:pid>/edit", methods=["GET", "POST"])
@login_required
def product_edit(pid):
    if request.method == "POST":
        try:
            call_proc("sp_update_product", [pid] + product_args(request.form), commit=True)
            flash("Product updated.", "success")
            return redirect(url_for("products"))
        except DBError as e:
            flash(str(e), "danger")
            return render_template("products/detail.html", product=request.form, pid=pid)
    rows = call_proc("sp_get_product", [pid])[0]
    if not rows:
        flash("Product not found.", "warning")
        return redirect(url_for("products"))
    return render_template("products/detail.html", product=rows[0], pid=pid)

@app.route("/products/<int:pid>/delete", methods=["POST"])
@login_required
def product_delete(pid):
    try:
        call_proc("sp_delete_product", [pid], commit=True)
        flash("Product deleted.", "success")
    except DBError as e:
        flash(str(e), "danger")              # "Cannot delete: this product has been sold..."
    return redirect(url_for("products"))

# Retailers
def store_options():
    """Stores for the dropdown; an empty list if the query fails."""
    try:
        return call_proc("sp_list_stores")[0]
    except DBError as e:
        flash(str(e), "danger")
        return []

def retailer_args(f):
    return [f.get("contact_email", ""), f.get("retailer_name", ""), f.get("website_url", "")]

def retailer_form(retailer, old_email=None):
    return render_template("retailers/detail.html", retailer=retailer,
                           stores=store_options(), old_email=old_email)

@app.route("/retailers")
@login_required
def retailers():
    try:
        rows = call_proc("sp_list_retailers")[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("retailers/list.html", retailers=rows)

@app.route("/retailers/new", methods=["GET", "POST"])
@login_required
def retailer_new():
    if request.method == "POST":
        try:
            call_proc("sp_add_retailer", retailer_args(request.form), commit=True)
            flash(f"Retailer {request.form.get('retailer_name')} created.", "success")
            return redirect(url_for("retailers"))
        except DBError as e:
            flash(str(e), "danger")
    return retailer_form(request.form)

@app.route("/retailers/<email>/edit", methods=["GET", "POST"])
@login_required
def retailer_edit(email):
    if request.method == "POST":
        f = request.form
        if not f.get("retailer_name", "").strip():   # sp_update_retailer does not check this
            flash("Retailer name is required.", "danger")
            return retailer_form(f, old_email=email)
        try:
            call_proc("sp_update_retailer", [email] + retailer_args(f), commit=True)
            flash("Retailer updated.", "success")
            return redirect(url_for("retailers"))
        except DBError as e:
            flash(str(e), "danger")
            return retailer_form(f, old_email=email)
    try:
        rows = call_proc("sp_get_retailer", [email])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    if not rows:
        flash("Retailer not found.", "warning")
        return redirect(url_for("retailers"))
    return retailer_form(rows[0], old_email=email)

@app.route("/retailers/<email>/delete", methods=["POST"])
@login_required
def retailer_delete(email):
    try:
        call_proc("sp_delete_retailer", [email], commit=True)
        flash("Retailer deleted.", "success")
    except DBError as e:
        flash(str(e), "danger")
    return redirect(url_for("retailers"))


# Listings
LISTING_STATUSES = ["active", "inactive", "out_of_stock"]

def listing_values(f):
    """Validate price, stock and status from the form. Raises ValueError with a readable message."""
    try:
        price = Decimal(f.get("price", "").strip())
        stock = int(f.get("stock_qty", "").strip())
    except (InvalidOperation, ValueError):
        raise ValueError("Price must be a number (e.g. 19.99) and stock a whole number.")
    if not price.is_finite() or price <= 0 or price >= 10**8:
        raise ValueError("Price must be greater than 0 and less than 100,000,000.")
    if stock < 0:
        raise ValueError("Stock cannot be negative.")
    status = f.get("listing_status", "")
    if status not in LISTING_STATUSES:
        raise ValueError("Please choose a valid status.")
    return price, stock, status

def listing_form(listing, lid=None):
    try:
        retailers = call_proc("sp_retailer_options")[0]
        products = call_proc("sp_product_options")[0]
    except DBError as e:
        flash(str(e), "danger"); retailers, products = [], []
    return render_template("listings/detail.html", listing=listing, lid=lid,
                           retailers=retailers, products=products, statuses=LISTING_STATUSES)

@app.route("/listings")
@login_required
def listings():
    q = request.args.get("q", "").strip()
    try:
        rows = call_proc("sp_list_listings", [q])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("listings/list.html", listings=rows, q=q)

@app.route("/listings/new", methods=["GET", "POST"])
@login_required
def listing_new():
    f = request.form
    if request.method == "POST":
        try:
            if not f.get("retailer_email") or not f.get("product_id", "").isdigit():
                raise ValueError("Please choose a retailer and a product.")
            price, stock, status = listing_values(f)
            call_proc("sp_add_listing",
                      [f["retailer_email"], int(f["product_id"]), price, stock, status], commit=True)
            flash("Listing created.", "success")
            return redirect(url_for("listings"))
        except (ValueError, DBError) as e:
            flash(str(e), "danger")
    return listing_form(f)

@app.route("/listings/<int:lid>/edit", methods=["GET", "POST"])
@login_required
def listing_edit(lid):
    if request.method == "POST":
        try:
            price, stock, status = listing_values(request.form)
            call_proc("sp_update_listing", [lid, price, stock, status], commit=True)
            flash("Listing updated.", "success")
            return redirect(url_for("listings"))
        except (ValueError, DBError) as e:
            flash(str(e), "danger")
    try:
        rows = call_proc("sp_get_listing", [lid])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    if not rows:
        flash("Listing not found.", "warning")
        return redirect(url_for("listings"))
    listing = rows[0]
    if request.method == "POST":
        listing.update(request.form.to_dict())
    return listing_form(listing, lid=lid)

@app.route("/listings/<int:lid>/delete", methods=["POST"])
@login_required
def listing_delete(lid):
    try:
        call_proc("sp_delete_listing", [lid], commit=True)
        flash("Listing deleted.", "success")
    except DBError as e:
        flash(str(e), "danger")
    return redirect(url_for("listings"))

# Customers
@app.route("/customers")
@login_required
def customers():
    q = request.args.get("q", "").strip()
    try:
        rows = call_proc("sp_list_customers", [q])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("customers/list.html", customers=rows, q=q)

@app.route("/customers/<email>")
@login_required
def customer_detail(email):
    try:
        profile, addresses, cart, orders = call_proc("sp_get_customer", [email])
    except DBError as e:
        flash(str(e), "danger")
        return redirect(url_for("customers"))
    if not profile:
        flash("Customer not found.", "warning")
        return redirect(url_for("customers"))
    cart_total = sum(item["line_total"] for item in cart)
    return render_template("customers/detail.html", customer=profile[0], addresses=addresses,
                           cart=cart, cart_total=cart_total, orders=orders)

@app.route("/customers/<email>/edit", methods=["GET", "POST"])
@login_required
def customer_edit(email):
    if request.method == "POST":
        f = request.form
        new_email = f.get("email", "").strip().lower()
        try:
            call_proc("sp_update_customer", [email, new_email, f.get("username", "")], commit=True)
            flash("Customer updated.", "success")
            return redirect(url_for("customer_detail", email=new_email))
        except DBError as e:
            flash(str(e), "danger")
            return render_template("customers/detail.html", customer=f, old_email=email)
    try:
        profile = call_proc("sp_get_customer", [email])[0]
    except DBError as e:
        flash(str(e), "danger"); profile = []
    if not profile:
        flash("Customer not found.", "warning")
        return redirect(url_for("customers"))
    return render_template("customers/detail.html", customer=profile[0], old_email=email)

@app.route("/customers/<email>/delete", methods=["POST"])
@login_required
def customer_delete(email):
    try:
        call_proc("sp_delete_customer", [email], commit=True)
        flash("Customer deleted.", "success")
        return redirect(url_for("customers"))
    except DBError as e:
        flash(str(e), "danger")
        return redirect(url_for("customer_detail", email=email))

# Orders
ORDER_STATUSES = ["pending", "completed", "cancelled"]
PAYMENT_STATUSES = ["pending", "completed", "failed", "refunded"]
DELIVERY_STATUSES = ["pending", "shipped", "delivered"]
CARRIERS = ["UPS", "FedEx", "USPS", "DHL"]

STATUS_BADGES = {"pending": "bg-warning text-dark", "completed": "bg-success", "cancelled": "bg-secondary",
                 "failed": "bg-danger", "refunded": "bg-info text-dark", "shipped": "bg-primary",
                 "delivered": "bg-success", "none": "bg-light text-dark"}

@app.context_processor
def inject_badges():
    """Make STATUS_BADGES available to every template as `badge`."""
    return {"badge": STATUS_BADGES}

def choice(f, field, allowed):
    """Return the form value if it is one of `allowed`, else raise ValueError."""
    value = f.get(field, "")
    if value not in allowed:
        raise ValueError(f"Invalid {field.replace('_', ' ')}.")
    return value

@app.route("/orders")
@login_required
def orders():
    status = request.args.get("status", "")
    if status not in ORDER_STATUSES:
        status = ""
    try:
        rows = call_proc("sp_list_sales", [status])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("orders/list.html", orders=rows, status=status, statuses=ORDER_STATUSES)

@app.route("/orders/<int:sid>")
@login_required
def order_detail(sid):
    try:
        header, items = call_proc("sp_get_sale", [sid])
    except DBError as e:
        flash(str(e), "danger")
        return redirect(url_for("orders"))
    if not header:
        flash("Order not found.", "warning")
        return redirect(url_for("orders"))
    return render_template("orders/detail.html", o=header[0], items=items,
                           order_statuses=ORDER_STATUSES, payment_statuses=PAYMENT_STATUSES,
                           delivery_statuses=DELIVERY_STATUSES, carriers=CARRIERS)

@app.route("/orders/<int:sid>/status", methods=["POST"])
@login_required
def order_update_status(sid):
    try:
        call_proc("sp_update_order_status",
                  [sid, choice(request.form, "order_status", ORDER_STATUSES)], commit=True)
        flash("Order status updated.", "success")
    except (ValueError, DBError) as e:
        flash(str(e), "danger")
    return redirect(url_for("order_detail", sid=sid))

@app.route("/orders/<int:sid>/payment", methods=["POST"])
@login_required
def order_update_payment(sid):
    try:
        call_proc("sp_update_payment_status",
                  [sid, choice(request.form, "payment_status", PAYMENT_STATUSES)], commit=True)
        flash("Payment status updated.", "success")
    except (ValueError, DBError) as e:
        flash(str(e), "danger")
    return redirect(url_for("order_detail", sid=sid))

@app.route("/orders/<int:sid>/delivery", methods=["POST"])
@login_required
def order_update_delivery(sid):
    f = request.form
    try:
        call_proc("sp_update_delivery",
                  [sid, choice(f, "delivery_status", DELIVERY_STATUSES),
                   f.get("carrier", ""), f.get("tracking_number", "")], commit=True)
        flash("Delivery updated.", "success")
    except (ValueError, DBError) as e:
        flash(str(e), "danger")
    return redirect(url_for("order_detail", sid=sid))

# Reviews
@app.route("/reviews")
@login_required
def reviews():
    max_rating = request.args.get("max_rating", "")
    max_rating = int(max_rating) if max_rating in ("1", "2", "3", "4") else None
    try:
        rows = call_proc("sp_list_reviews", [max_rating])[0]
    except DBError as e:
        flash(str(e), "danger"); rows = []
    return render_template("reviews/list.html", reviews=rows, max_rating=max_rating)

@app.route("/reviews/<int:rid>/delete", methods=["POST"])
@login_required
def review_delete(rid):
    try:
        call_proc("sp_delete_review", [rid], commit=True)
        flash("Review deleted.", "success")
    except DBError as e:
        flash(str(e), "danger")
    return redirect(url_for("reviews", max_rating=request.form.get("max_rating") or None))

# Reports
@app.route("/reports")
@login_required
def reports():
    try:
        threshold = int(request.args.get("threshold", 50))
    except ValueError:
        threshold = 50
    threshold = max(0, min(threshold, 1000))
    try:
        by_retailer = call_proc("sp_report_revenue_by_retailer")[0]
        monthly = call_proc("sp_report_monthly_sales")[0]
        categories = call_proc("sp_report_category_summary")[0]
        restock = call_proc("sp_report_restock_alerts", [threshold])[0]
    except DBError as e:
        flash(str(e), "danger")
        by_retailer, monthly, categories, restock = [], [], [], []
    chart_data = {
        "months": [r["month"] for r in monthly],
        "monthly_revenue": [float(r["revenue"]) for r in monthly],
        "monthly_orders": [r["orders"] for r in monthly],
        "retailers": [r["retailer_name"] for r in by_retailer],
        "retailer_revenue": [float(r["revenue"]) for r in by_retailer],
    }
    return render_template("reports.html", chart_data=chart_data, categories=categories,
                           restock=restock, threshold=threshold)

# Error

@app.errorhandler(404)
def not_found(e):
    return render_template("error.html", code=404, title="Page not found",
                           message="The page you asked for does not exist."), 404

@app.errorhandler(405)
def method_not_allowed(e):
    return render_template("error.html", code=405, title="Action not allowed",
                           message="That action can't be done from a link. Use the buttons on the page."), 405

@app.errorhandler(DBError)
def database_error(e):
    """Safety net for any DBError a route does not catch itself."""
    return render_template("error.html", code=500, title="Database error", message=str(e)), 500

@app.errorhandler(500)
def server_error(e):
    return render_template("error.html", code=500, title="Something went wrong",
                           message="An unexpected error occurred. Please try again."), 500
