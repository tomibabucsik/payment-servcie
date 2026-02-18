-- liquibase formatted sql
-- changeset: 003_create_idempotency_record_table
-- comment: Create idempotency_record table. Prevents duplicate transfers via idempotency keys.

CREATE TABLE idempotency_record (
    idempotency_key VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL,
    response_body TEXT,
    response_status INT,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_idempotency_record PRIMARY KEY (idempotency_key)
);

-- rollback DROP TABLE IF EXISTS idempotency_record;