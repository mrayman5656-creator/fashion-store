USE fashion_store;

CREATE TABLE IF NOT EXISTS shipping_companies (
  id                      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  code                    VARCHAR(40)  NOT NULL,
  name_ar                 VARCHAR(100) NOT NULL,
  name_en                 VARCHAR(100) NOT NULL,
  tracking_url_template   VARCHAR(500) NULL,
  base_fee                DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  free_shipping_threshold DECIMAL(10,2) NULL,
  status                  ENUM('active','inactive') NOT NULL DEFAULT 'active',
  created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at              TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_shipping_companies_code (code),
  CONSTRAINT chk_sc_base_fee  CHECK (base_fee >= 0),
  CONSTRAINT chk_sc_threshold CHECK (free_shipping_threshold IS NULL OR free_shipping_threshold >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;