import os
import mysql.connector
from mysql.connector import Error
from flask import g

DB_CONFIG = {
    "host": os.environ.get("DB_HOST", "localhost"),
    "user": os.environ.get("DB_USER", "root"),
    "password": os.environ.get("DB_PASSWORD", ""),
    "database": "ecommerce_site",
}

class DBError(Exception):
    """A database error whose message is safe to show the user."""

def get_conn():
    if "conn" not in g:                      # one connection per request
        g.conn = mysql.connector.connect(**DB_CONFIG)
    return g.conn

def close_conn(exc=None):
    conn = g.pop("conn", None)
    if conn is not None:
        conn.close()

def call_proc(name, args=(), commit=False):
    """Call a stored procedure. Returns a list of result sets, each a list of dicts."""
    conn = cur = None
    try:
        conn = get_conn()
        cur = conn.cursor()
        cur.callproc(name, args)
        results = []
        for rs in cur.stored_results():
            cols = [d[0] for d in rs.description]
            results.append([dict(zip(cols, row)) for row in rs.fetchall()])
        if commit:
            conn.commit()
        return results
    except Error as e:
        if conn is not None and conn.is_connected():
            conn.rollback()
        if e.errno == 1644:                  # SIGNAL SQLSTATE '45000' from our procedures
            raise DBError(e.msg) from e
        if e.errno in (1045, 1049, 2003, 2005, 2013):    # bad login / no database / server down
            raise DBError("Cannot connect to the database. Check that MySQL is running, "
                          "DB_PASSWORD is correct, and ecommerce_site has been imported.") from e
        raise DBError(f"Database error {e.errno}: {e.msg}") from e
    finally:
        if cur is not None:
            cur.close()