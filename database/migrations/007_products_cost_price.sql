USE fashion_store;

ALTER TABLE products
  ADD COLUMN cost_price DECIMAL(10,2) NULL AFTER compare_at_price,
  ADD CONSTRAINT chk_products_cost_price CHECK (cost_price IS NULL OR cost_price >= 0);