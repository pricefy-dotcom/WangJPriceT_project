"""
generate_seed.py - writes seed.sql, the sample data for ecommerce_site.

Run:  python generate_seed.py      (creates seed.sql next to this file)
Then: mysql -u root -p ecommerce_site < seed.sql

The data is fake but realistic. random.seed(5200) makes every run produce
the exact same rows, so both teammates get an identical database.
"""
import random
from datetime import datetime, timedelta
from pathlib import Path

from werkzeug.security import generate_password_hash  # ships with Flask

random.seed(5200)                       # deterministic output
NOW = datetime(2026, 11, 30, 9, 0, 0)   # "today" for the sample data
out = []                                # SQL lines collect here


def q(value):
    """Turn a Python value into a SQL literal (quotes escaped, None -> NULL)."""
    if value is None:
        return "NULL"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, datetime):
        return f"'{value:%Y-%m-%d %H:%M:%S}'"
    return "'" + str(value).replace("\\", "\\\\").replace("'", "''") + "'"


def insert(table, columns, rows):
    """Append one multi-row INSERT statement for `rows`."""
    values = ",\n  ".join("(" + ", ".join(q(v) for v in row) + ")" for row in rows)
    out.append(f"INSERT INTO {table} ({', '.join(columns)}) VALUES\n  {values};")


def rand_date(start, end):
    """Random datetime between two datetimes."""
    return start + timedelta(seconds=random.randint(0, int((end - start).total_seconds())))


# ---------------------------------------------------------------- store
stores = [
    ("https://www.shopsphere.com", "ShopSphere", "General marketplace for everyday goods."),
    ("https://outlet.shopsphere.com", "ShopSphere Outlet", "Discounted and clearance merchandise."),
]
insert("store", ["website_url", "store_name", "description"], stores)

# ---------------------------------------------------------------- retailers
retailer_names = [
    "Harbor Goods", "Summit Supply Co", "Bluefin Electronics", "Maple & Oak Home",
    "Trailhead Outfitters", "Pixel Parade", "Copper Kettle Kitchen", "Northwind Sports",
    "Little Sprout Kids", "Urban Thread", "Brightside Beauty", "Gearbox Tools",
    "Paperleaf Books", "Petal & Paw", "Velocity Fitness",
]
retailers = []
for i, name in enumerate(retailer_names):
    email = name.lower().replace(" & ", "").replace(" ", "") + "@sellers.shopsphere.com"
    site = stores[1][0] if i % 5 == 4 else stores[0][0]    # every 5th seller on the outlet
    retailers.append((email, name, site))
insert("retailer", ["contact_email", "retailer_name", "website_url"], retailers)

# ---------------------------------------------------------------- products
catalog = {   # category -> (brands, item names, price range)
    "Electronics": (["Voltra", "Nexon", "Auralink"],
                    ["Wireless Earbuds", "Bluetooth Speaker", "USB-C Charger", "Smart Watch",
                     "Noise Cancelling Headphones", "Portable Power Bank"], (15, 250)),
    "Home & Kitchen": (["Hearthly", "CasaPrime"],
                       ["Nonstick Frying Pan", "Chef Knife", "French Press", "Cutting Board Set",
                        "Air Fryer", "Throw Blanket"], (12, 150)),
    "Sports & Outdoors": (["TrailPeak", "Stridewell"],
                          ["Yoga Mat", "Hiking Backpack", "Insulated Water Bottle",
                           "Resistance Bands", "Camping Lantern", "Running Belt"], (10, 120)),
    "Books": (["Lantern Press", "Quillworks"],
              ["Intro to Databases", "Python Crash Notes", "Mystery at Pier 9",
               "The Mountain Cookbook", "Data Science Field Guide"], (9, 60)),
    "Beauty": (["Glowen", "PureLeaf"],
               ["Moisturizing Cream", "Vitamin C Serum", "Sunscreen SPF 50", "Lip Balm Set"], (6, 45)),
    "Toys": (["Brickly", "FunForge"],
             ["Building Block Set", "Puzzle 1000 Pieces", "Remote Control Car", "Plush Bear"], (8, 90)),
    "Pet Supplies": (["Pawsome"],
                     ["Dog Leash", "Cat Scratching Post", "Pet Bed", "Chew Toy Pack"], (7, 70)),
    "Tools": (["Ironclad"],
              ["Cordless Drill", "Screwdriver Set", "Tape Measure", "Work Gloves"], (8, 160)),
}
products, base_price = [], {}
pid = 0
for category, (brands, items, (lo, hi)) in catalog.items():
    for item in items:
        for brand in brands:
            pid += 1
            products.append((pid, item, category, brand,
                             f"{brand} {item.lower()} for everyday use."))
            base_price[pid] = round(random.uniform(lo, hi), 2)
insert("product", ["product_id", "product_name", "category", "brand", "description"], products)

# ---------------------------------------------------------------- store_inventory
# Each product is listed by 1-3 retailers at slightly different prices.
listings, lid = [], 0
listing_price, listing_stock, active_listings = {}, {}, []
for p in products:
    for r in random.sample(retailers, random.randint(1, 3)):
        lid += 1
        price = round(base_price[p[0]] * random.uniform(0.9, 1.15), 2)
        stock = random.randint(40, 300)
        status = "inactive" if random.random() < 0.06 else "active"
        listings.append((lid, r[0], p[0], price, stock, status))
        listing_price[lid], listing_stock[lid] = price, stock
        if status == "active":
            active_listings.append(lid)
insert("store_inventory",
       ["listing_id", "retailer_email", "product_id", "price", "stock_qty", "listing_status"],
       listings)

# ---------------------------------------------------------------- zip codes (location)
zips = [
    ("02115", "Boston", "MA"), ("02116", "Boston", "MA"), ("02139", "Cambridge", "MA"),
    ("02144", "Somerville", "MA"), ("02453", "Waltham", "MA"), ("01701", "Framingham", "MA"),
    ("03101", "Manchester", "NH"), ("03301", "Concord", "NH"), ("02903", "Providence", "RI"),
    ("06103", "Hartford", "CT"), ("10001", "New York", "NY"), ("11201", "Brooklyn", "NY"),
    ("19103", "Philadelphia", "PA"), ("20001", "Washington", "DC"), ("30303", "Atlanta", "GA"),
    ("33101", "Miami", "FL"), ("60601", "Chicago", "IL"), ("73301", "Austin", "TX"),
    ("80202", "Denver", "CO"), ("85004", "Phoenix", "AZ"), ("94105", "San Francisco", "CA"),
    ("90012", "Los Angeles", "CA"), ("98101", "Seattle", "WA"), ("97201", "Portland", "OR"),
    ("55401", "Minneapolis", "MN"), ("48226", "Detroit", "MI"), ("43215", "Columbus", "OH"),
    ("37203", "Nashville", "TN"), ("28202", "Charlotte", "NC"), ("04101", "Portland", "ME"),
]
insert("zip_code", ["zip_code", "city", "state"], zips)

# ---------------------------------------------------------------- customers
first = ["Ava", "Liam", "Mia", "Noah", "Emma", "Ethan", "Olivia", "Lucas", "Sofia", "Mason",
         "Chloe", "Leo", "Grace", "Owen", "Zoe", "Caleb", "Aria", "Jack", "Nora", "Ryan",
         "Priya", "Wei", "Diego", "Amara", "Kenji"]
last = ["Nguyen", "Smith", "Garcia", "Patel", "Kim", "Brown", "Lopez", "Chen", "Davis", "Wilson",
        "Martin", "Clark", "Lee", "Walker", "Young", "Hall", "Rivera", "Scott", "Adams", "Baker"]
customer_hash = generate_password_hash("Customer123!")   # demo password for every customer
users, used = [], set()
while len(users) < 100:
    f, l = random.choice(first), random.choice(last)
    username = f"{f.lower()}{l.lower()}{random.randint(1, 99)}"
    if username in used:
        continue
    used.add(username)
    email = f"{f.lower()}.{l.lower()}{random.randint(1, 999)}@example.com"
    created = rand_date(datetime(2024, 6, 1), datetime(2025, 9, 1))
    users.append((email, username, customer_hash, created, f"{f} {l}"))
insert("app_user", ["email", "username", "password_hash", "created_at"],
       [u[:4] for u in users])

# ---------------------------------------------------------------- addresses
streets = ["Main St", "Oak Ave", "Huntington Ave", "Elm St", "Beacon St", "Park Rd",
           "Maple Dr", "Washington St", "Pine St", "Boylston St"]
addresses, aid, user_addresses = [], 0, {}
for u in users:
    for _ in range(random.choice([1, 1, 2, 2, 3])):
        aid += 1
        addresses.append((aid, u[0], u[4], f"{random.randint(1, 999)} {random.choice(streets)}",
                          random.choice(zips)[0]))
        user_addresses.setdefault(u[0], []).append(aid)
insert("address", ["address_id", "user_email", "recipient_name", "street_address", "zip_code"],
       addresses)

# ---------------------------------------------------------------- carts + cart items
carts, cart_items, cid = [], [], 0
for u in random.sample(users, 55):
    cid += 1
    created = rand_date(datetime(2026, 9, 1), NOW - timedelta(days=1))
    carts.append((cid, u[0], created, created))
    for l in random.sample(active_listings, random.randint(1, 4)):
        cart_items.append((cid, l, random.randint(1, 3)))
insert("checkout_cart", ["cart_id", "user_email", "created_at", "updated_at"], carts)
insert("cart_item", ["cart_id", "listing_id", "quantity"], cart_items)

# ---------------------------------------------------------------- sales, items, payments, deliveries
# Sales are inserted as 'pending' so the triggers check and decrement stock.
# Cancelled orders are then UPDATEd to 'cancelled' so the trigger restocks them.
carriers = ["UPS", "FedEx", "USPS", "DHL"]
sales, sale_items, payments, deliveries, cancels, completes = [], [], [], [], [], []
tracking_seq = 100000
for sid in range(1, 151):
    u = random.choice(users)
    roll = random.random()
    if roll < 0.70:                                   # finished orders spread over the year
        status = "completed"
        date = rand_date(datetime(2025, 12, 1), NOW - timedelta(days=12))
    elif roll < 0.85:                                 # recent, still in progress
        status = "pending"
        date = rand_date(NOW - timedelta(days=10), NOW - timedelta(hours=2))
    else:
        status = "cancelled"
        date = rand_date(datetime(2025, 12, 1), NOW - timedelta(days=5))
    sales.append((sid, u[0], random.choice(user_addresses[u[0]]), date, "pending"))

    total = 0.0
    for l in random.sample(active_listings, random.randint(1, 3)):
        qty = random.randint(1, 3)
        sale_items.append((sid, l, qty, listing_price[l]))
        total += qty * listing_price[l]
    total = round(total, 2)

    if status == "completed":
        completes.append(sid)
        payments.append((sid, total, "completed", date + timedelta(minutes=5)))
        tracking_seq += 1
        deliveries.append((sid, random.choice(carriers), f"TRK{tracking_seq}", "delivered"))
    elif status == "pending":
        pay_status = random.choice(["completed", "completed", "pending"])
        payments.append((sid, total, pay_status,
                         date + timedelta(minutes=5) if pay_status == "completed" else None))
        if pay_status == "completed" and random.random() < 0.6:
            tracking_seq += 1
            deliveries.append((sid, random.choice(carriers), f"TRK{tracking_seq}", "shipped"))
        elif random.random() < 0.5:
            deliveries.append((sid, random.choice(carriers), None, "pending"))
    else:
        cancels.append(sid)
        payments.append((sid, total, random.choice(["completed", "failed"]), date + timedelta(minutes=5)))

insert("sale", ["sale_id", "user_email", "address_id", "order_date", "order_status"], sales)
insert("sale_item", ["sale_id", "listing_id", "quantity", "unit_price"], sale_items)
insert("payment", ["sale_id", "amount", "payment_status", "paid_at"], payments)
insert("delivery", ["sale_id", "carrier", "tracking_number", "delivery_status"], deliveries)
out.append(f"UPDATE sale SET order_status = 'completed' WHERE sale_id IN ({', '.join(map(str, completes))});")
out.append(f"UPDATE sale SET order_status = 'cancelled' WHERE sale_id IN ({', '.join(map(str, cancels))});")

# ---------------------------------------------------------------- reviews
comments = {
    5: ["Exactly what I needed.", "Excellent quality, would buy again.", "Love it!"],
    4: ["Very good, minor issues.", "Solid product for the price.", "Works well."],
    3: ["It's okay.", "Average, does the job.", "Mixed feelings."],
    2: ["Not great, broke after a month.", "Lower quality than expected."],
    1: ["Arrived damaged.", "Would not recommend.", "Did not work at all."],
}
reviews, seen = [], set()
while len(reviews) < 150:
    u, p = random.choice(users), random.choice(products)
    if (u[0], p[0]) in seen:            # respects UNIQUE(user_email, product_id)
        continue
    seen.add((u[0], p[0]))
    rating = random.choices([5, 4, 3, 2, 1], weights=[40, 30, 15, 9, 6])[0]
    reviews.append((u[0], p[0], rating, random.choice(comments[rating]),
                    rand_date(datetime(2025, 12, 1), NOW)))
insert("review", ["user_email", "product_id", "rating", "comment", "created_at"], reviews)

# ---------------------------------------------------------------- admins
admins = [
    ("admin", generate_password_hash("Admin123!"), "Demo Administrator", "Administrator"),
    ("jwang", generate_password_hash("Admin123!"), "Jingcheng Wang", "Operations Manager"),
    ("tprice", generate_password_hash("Admin123!"), "Tyler Price", "Catalog Manager"),
]
insert("admin", ["username", "password_hash", "full_name", "position"], admins)

# ---------------------------------------------------------------- write file
header = "-- Sample data for ecommerce_site (generated by generate_seed.py)\nUSE ecommerce_site;\n"
Path(__file__).with_name("seed.sql").write_text(header + "\n\n".join(out) + "\n")
print("seed.sql written")
