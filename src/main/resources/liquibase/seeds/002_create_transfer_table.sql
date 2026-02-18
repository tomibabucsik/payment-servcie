-- liquibase formatted sql
-- changeset 002_create_transfer_table
-- comment: Create transfer table. Records all fund transfers between accounts.

CREATE TABLE transfer (
    id BIGINT NOT NULL AUTO_INCREMENT,
    from_account_id BIGINT,
    to_account_id BIGINT NOT NULL,
    source_amount DECIMAL(19,6) NOT NULL,
    target_amount DECIMAL(19,6) NOT NULL,
    source_currency VARCHAR(3) NOT NULL,
    target_currency VARCHAR(3) NOT NULL,
    exchange_rate DECIMAL(19,6),
    status VARCHAR(20) NOT NULL,
    idempotency_key VARCHAR(255) NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_transfer PRIMARY KEY (id),
    CONSTRAINT uq_transfer_idempotency_key UNIQUE (idempotency_key),
    CONSTRAINT fk_transfer_from_account FOREIGN KEY (from_account_id) REFERENCES account(id),
    CONSTRAINT fk_transfer_to_account FOREIGN KEY (to_account_id) REFERENCES account(id)
);

-- rollback DROP TABLE IF EXISTS transfer;