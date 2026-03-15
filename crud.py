import mysql.connector

# ── DATABASE CONNECTION ──────────────────────────────────────
conn = mysql.connector.connect(
    host="localhost",
    user="root",           # change if your MySQL username is different
    password="mysql@1221",           # put your MySQL password here
    database="order_management"
)
cursor = conn.cursor()

# ════════════════════════════════════════════════════════════
# CREATE — Add a new customer
# ════════════════════════════════════════════════════════════
def add_customer(name, email, city, signup_date):
    sql = """INSERT INTO customers (name, email, city, signup_date) 
             VALUES (%s, %s, %s, %s)"""
    cursor.execute(sql, (name, email, city, signup_date))
    conn.commit()
    print(f"✅ Customer '{name}' added successfully!")

# ════════════════════════════════════════════════════════════
# READ — View all customers
# ════════════════════════════════════════════════════════════
def view_customers():
    cursor.execute("SELECT * FROM customers")
    rows = cursor.fetchall()
    print("\n── ALL CUSTOMERS ──────────────────────────")
    for row in rows:
        print(f"ID: {row[0]} | Name: {row[1]} | City: {row[3]}")
    print("───────────────────────────────────────────\n")

# ════════════════════════════════════════════════════════════
# READ — Top customers by revenue
# ════════════════════════════════════════════════════════════
def top_customers():
    sql = """
        SELECT c.name, c.city,
               COUNT(o.order_id) AS total_orders,
               ROUND(SUM(p.price * o.quantity), 2) AS total_spent
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN products p ON o.product_id = p.product_id
        GROUP BY c.customer_id
        ORDER BY total_spent DESC
        LIMIT 5
    """
    cursor.execute(sql)
    rows = cursor.fetchall()
    print("\n── TOP 5 CUSTOMERS BY REVENUE ─────────────")
    for i, row in enumerate(rows, 1):
        print(f"{i}. {row[0]} ({row[1]}) | Orders: {row[2]} | Spent: ₹{row[3]}")
    print("───────────────────────────────────────────\n")

# ════════════════════════════════════════════════════════════
# CREATE — Place a new order
# ════════════════════════════════════════════════════════════
def place_order(customer_id, product_id, quantity, order_date):
    sql = """INSERT INTO orders (customer_id, product_id, quantity, order_date, status)
             VALUES (%s, %s, %s, %s, 'Pending')"""
    cursor.execute(sql, (customer_id, product_id, quantity, order_date))
    conn.commit()
    print(f"✅ Order placed successfully!")

# ════════════════════════════════════════════════════════════
# UPDATE — Update order status
# ════════════════════════════════════════════════════════════
def update_order_status(order_id, new_status):
    sql = "UPDATE orders SET status = %s WHERE order_id = %s"
    cursor.execute(sql, (new_status, order_id))
    conn.commit()
    print(f"✅ Order {order_id} updated to '{new_status}'")

# ════════════════════════════════════════════════════════════
# DELETE — Remove a customer
# ════════════════════════════════════════════════════════════
def delete_customer(customer_id):
    sql = "DELETE FROM customers WHERE customer_id = %s"
    cursor.execute(sql, (customer_id,))
    conn.commit()
    print(f"✅ Customer {customer_id} deleted.")

# ════════════════════════════════════════════════════════════
# REVENUE REPORT
# ════════════════════════════════════════════════════════════
def revenue_by_category():
    sql = """
        SELECT p.category,
               COUNT(o.order_id) AS total_orders,
               ROUND(SUM(p.price * o.quantity), 2) AS revenue
        FROM orders o
        JOIN products p ON o.product_id = p.product_id
        GROUP BY p.category
        ORDER BY revenue DESC
    """
    cursor.execute(sql)
    rows = cursor.fetchall()
    print("\n── REVENUE BY CATEGORY ────────────────────")
    for row in rows:
        print(f"{row[0]} | Orders: {row[1]} | Revenue: ₹{row[2]}")
    print("───────────────────────────────────────────\n")

# ════════════════════════════════════════════════════════════
# RUN ALL FUNCTIONS
# ════════════════════════════════════════════════════════════
if __name__ == "__main__":
    print("\n====== CUSTOMER ORDER MANAGEMENT SYSTEM ======\n")
    
    view_customers()
    top_customers()
    revenue_by_category()
    
    # Test adding a new customer
    add_customer("Test User", "test@email.com", "Bangalore", "2024-03-01")
    
    # Test placing an order
    place_order(customer_id=1, product_id=3, quantity=1, order_date="2024-03-15")
    
    # Test updating order status
    update_order_status(order_id=1, new_status="Returned")
    
    print("\n====== ALL OPERATIONS COMPLETE ✅ ======\n")