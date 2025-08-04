# app/db_connection.py

import psycopg2
import os

DB_CONFIG = dict(
    dbname=os.getenv("DB_NAME", "neondb"),
    user=os.getenv("DB_USER", "neondb_owner"),
    password=os.getenv("DB_PASS", "npg_2MZr3fCSvgaI"),
    host=os.getenv("DB_HOST", "ep-cold-salad-abmhth32-pooler.eu-west-2.aws.neon.tech"),
    port=int(os.getenv("DB_PORT", 5432)),
    sslmode="require"
)

def get_connection():
    return psycopg2.connect(**DB_CONFIG)
