# app/test_db.py
from app.load_mock_data import get_connection

with get_connection() as conn:
    with conn.cursor() as cur:
        cur.execute("SELECT current_database(), current_user;")
        print("Connected ", cur.fetchone())
