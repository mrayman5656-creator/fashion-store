USE fashion_store;

ALTER TABLE order_status_history
  ADD COLUMN status_type ENUM('order','payment','shipping') NOT NULL DEFAULT 'order' AFTER order_id,
  ADD KEY idx_order_history_type (order_id, status_type, created_at);