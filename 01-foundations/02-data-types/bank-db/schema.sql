-- Table bank_accounts
CREATE TABLE bank_accounts(
    id SERIAL PRIMARY KEY,
    owner_name VARCHAR(150) NOT NULL,
    balance NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE
);