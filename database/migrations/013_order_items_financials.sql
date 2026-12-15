USE fashion_store;

ALTER TABLE order_items
  ADD COLUMN cost_price      DECIMAL(10,2) NULL AFTER line_total,
  ADD COLUMN discount_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER cost_price,
  ADD COLUMN vat_rate        DECIMAL(5,2)  NOT NULL DEFAULT 15.00 AFTER discount_amount,
  ADD COLUMN vat_amount      DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER vat_rate,
  ADD CONSTRAINT chk_oi_cost     CHECK (cost_price IS NULL OR cost_price >= 0),
  ADD CONSTRAINT chk_oi_discount CHECK (discount_amount >= 0),
  ADD CONSTRAINT chk_oi_vat_rate CHECK (vat_rate >= 0 AND vat_rate <= 100),
  ADD CONSTRAINT chk_oi_vat_amt  CHECK (vat_amount >= 0);