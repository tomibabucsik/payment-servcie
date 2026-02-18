-- liquibase formatted sql
-- changeset: 001_create_account_table
-- comment: Create account table. Stores user accounts with balance and currency.

CREATE TABLE account (
    id BIGINT NOT NULL AUTO_INCREMENT,
    owner_name VARCHAR(255) NOT NULL,
    balance DECIMAL(19,6) NOT NULL,
    currency VARCHAR(3) NOT NULL,
    version BIGINT NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_account PRIMARY KEY (id)
);

-- rollback DROP TABLE IF EXISTS account;