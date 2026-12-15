USE fashion_store;

ALTER TABLE inventory_logs
  ADD COLUMN idempotency_key VARCHAR(100) NULL AFTER reference_id,
  ADD UNIQUE KEY uq_inventory_logs_idem (idempotency_key);