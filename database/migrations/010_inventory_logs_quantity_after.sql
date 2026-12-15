USE fashion_store;

ALTER TABLE inventory_logs
  ADD COLUMN quantity_after INT UNSIGNED NULL AFTER change_quantity;