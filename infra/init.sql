-- infra/init.sql

CREATE TABLE IF NOT EXISTS customers (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(150)        NOT NULL,
    email       VARCHAR(255) UNIQUE NOT NULL,
    country     VARCHAR(100),
    plan_tier   VARCHAR(50),
    is_active   BOOLEAN      DEFAULT TRUE,
    created_at  TIMESTAMP    DEFAULT NOW(),
    updated_at  TIMESTAMP    DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS products (
    id             SERIAL PRIMARY KEY,
    name           VARCHAR(100)  NOT NULL,
    tier           VARCHAR(50)   NOT NULL,
    monthly_price  NUMERIC(10,2),
    annual_price   NUMERIC(10,2),
    max_users      INT,
    is_active      BOOLEAN       DEFAULT TRUE,
    created_at     TIMESTAMP     DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS subscriptions (
    id             SERIAL PRIMARY KEY,
    customer_id    INT REFERENCES customers(id),
    product_id     INT REFERENCES products(id),
    billing_cycle  VARCHAR(20)  NOT NULL,
    status         VARCHAR(30)  NOT NULL,
    started_at     TIMESTAMP    NOT NULL,
    ended_at       TIMESTAMP,
    mrr            NUMERIC(10,2),
    created_at     TIMESTAMP    DEFAULT NOW(),
    updated_at     TIMESTAMP    DEFAULT NOW()
);