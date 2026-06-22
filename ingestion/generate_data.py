# ingestion/generate_data.py

import os
os.environ.setdefault("PYTHONUTF8", "1")

import random
from datetime import datetime, timedelta

import psycopg2
from dotenv import load_dotenv
from faker import Faker

load_dotenv()

fake = Faker("pt_BR")
random.seed(42)
Faker.seed(42)

conn = psycopg2.connect(
    host=os.getenv("OLTP_HOST", "localhost"),
    port=os.getenv("OLTP_PORT", 5433),
    dbname=os.getenv("OLTP_DB", "saas_dw"),
    user=os.getenv("OLTP_USER", "postgres"),
    password=os.getenv("OLTP_PASSWORD", "postgres"),
    options="-c client_encoding=utf8"
)
cur = conn.cursor()

PRODUCTS = [
    ("Starter",    "starter",     49.00,   490.00,   5),
    ("Pro",        "pro",        149.00,  1490.00,  20),
    ("Enterprise", "enterprise", 499.00,  4990.00, 999),
]

print("→ Inserindo produtos...")
for name, tier, monthly, annual, max_users in PRODUCTS:
    cur.execute(
        """
        INSERT INTO products (name, tier, monthly_price, annual_price, max_users)
        VALUES (%s, %s, %s, %s, %s)
        ON CONFLICT DO NOTHING
        """,
        (name, tier, monthly, annual, max_users),
    )

    TIERS   = ["free", "starter", "pro", "enterprise"]
WEIGHTS = [0.40,   0.30,      0.20,  0.10]
N_CUSTOMERS = 200

print(f"→ Inserindo {N_CUSTOMERS} clientes...")
customer_ids = []

for _ in range(N_CUSTOMERS):
    name       = fake.name()
    email      = fake.unique.email()
    country    = random.choice(["BR", "US", "DE", "FR", "MX"])
    plan_tier  = random.choices(TIERS, weights=WEIGHTS)[0]
    is_active  = random.random() > 0.10
    created_at = fake.date_time_between(start_date="-2y", end_date="now")

    cur.execute(
        """
        INSERT INTO customers (name, email, country, plan_tier, is_active, created_at, updated_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        RETURNING id
        """,
        (name, email, country, plan_tier, is_active, created_at, created_at),
    )
    customer_ids.append(cur.fetchone()[0])

    STATUSES = ["active", "churned", "trial", "paused"]
STATUS_W = [0.60,     0.20,      0.12,    0.08]
CYCLES   = ["monthly", "annual"]

print("→ Inserindo assinaturas...")
cur.execute("SELECT id, monthly_price, annual_price FROM products")
products_db = cur.fetchall()

for customer_id in customer_ids:
    product                       = random.choice(products_db)
    pid, monthly_price, annual_price = product
    cycle                         = random.choice(CYCLES)
    status                        = random.choices(STATUSES, weights=STATUS_W)[0]
    started_at                    = fake.date_time_between(start_date="-2y", end_date="-1m")
    ended_at                      = None
    mrr                           = float(monthly_price) if cycle == "monthly" else round(float(annual_price) / 12, 2)

    if status == "churned":
        ended_at = started_at + timedelta(days=random.randint(30, 365))

    cur.execute(
        """
        INSERT INTO subscriptions
            (customer_id, product_id, billing_cycle, status, started_at, ended_at, mrr)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        """,
        (customer_id, pid, cycle, status, started_at, ended_at, mrr),
    )

    conn.commit()
cur.close()
conn.close()

print("✅ Dados gerados com sucesso!")