USE fashion_store;

ALTER TABLE users
  ADD COLUMN role_id BIGINT UNSIGNED NULL AFTER role,
  ADD KEY idx_users_role_id (role_id),
  ADD CONSTRAINT fk_users_role_id FOREIGN KEY (role_id)
    REFERENCES roles (id) ON DELETE RESTRICT;