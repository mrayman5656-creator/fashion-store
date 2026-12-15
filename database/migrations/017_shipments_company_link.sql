USE fashion_store;

ALTER TABLE shipments
  ADD COLUMN shipping_company_id BIGINT UNSIGNED NULL AFTER order_id,
  ADD KEY idx_shipments_company (shipping_company_id),
  ADD CONSTRAINT fk_shipments_company FOREIGN KEY (shipping_company_id)
    REFERENCES shipping_companies (id) ON DELETE RESTRICT;
    