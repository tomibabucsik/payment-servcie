-- liquibase formatted sql
-- changeset: 004_create_outbox_event_table
-- comment: Create outbox_event table. Transactional outbox for publishing transfer events.

CREATE TABLE outbox_event (
    id BIGINT NOT NULL AUTO_INCREMENT,
    aggregate_id BIGINT NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    payload TEXT NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    processed_at DATETIME(6),
    CONSTRAINT pk_outbox_event PRIMARY KEY (id)
);

-- rollback DROP TABLE IF EXISTS outbox_event;