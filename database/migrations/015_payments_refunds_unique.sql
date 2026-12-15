USE fashion_store;

ALTER TABLE payments
  ADD COLUMN refunded_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER amount,
  MODIFY COLUMN status ENUM('pending','authorized','paid','failed','refunded','partially_refunded')
    NOT NULL DEFAULT 'pending',
  ADD UNIQUE KEY uq_payments_provider_txn (provider, provider_transaction_id),
  ADD CONSTRAINT chk_payments_refund
    CHECK (refunded_amount >= 0 AND refunded_amount <= amount);