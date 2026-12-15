USE fashion_store;

ALTER TABLE orders
  ADD COLUMN vat_rate DECIMAL(5,2) NOT NULL DEFAULT 15.00 AFTER tax_amount,
  ADD COLUMN coupon_code VARCHAR(60) NULL AFTER coupon_id,
  ADD CONSTRAINT chk_orders_vat_rate CHECK (vat_rate >= 0 AND vat_rate <= 100);