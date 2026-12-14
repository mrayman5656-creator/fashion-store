-- تم تنفيذه يدويًا في 2026-12-14. هذا سجل فقط، لا تشغّله مرة ثانية.
-- الهدف: منع حذف الأقسام والألوان والمقاسات والطلبات المرتبطة ببيانات أخرى.
USE fashion_store;

ALTER TABLE categories DROP FOREIGN KEY fk_categories_parent;
ALTER TABLE categories
  ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_id)
  REFERENCES categories (id) ON DELETE RESTRICT;

ALTER TABLE product_variants DROP FOREIGN KEY fk_variants_color;
ALTER TABLE product_variants
  ADD CONSTRAINT fk_variants_color FOREIGN KEY (color_id)
  REFERENCES colors (id) ON DELETE RESTRICT;

ALTER TABLE product_variants DROP FOREIGN KEY fk_variants_size;
ALTER TABLE product_variants
  ADD CONSTRAINT fk_variants_size FOREIGN KEY (size_id)
  REFERENCES sizes (id) ON DELETE RESTRICT;

ALTER TABLE order_items DROP FOREIGN KEY fk_order_items_order;
ALTER TABLE order_items
  ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
  REFERENCES orders (id) ON DELETE RESTRICT;

ALTER TABLE order_addresses DROP FOREIGN KEY fk_order_addresses_order;
ALTER TABLE order_addresses
  ADD CONSTRAINT fk_order_addresses_order FOREIGN KEY (order_id)
  REFERENCES orders (id) ON DELETE RESTRICT;

ALTER TABLE order_status_history DROP FOREIGN KEY fk_order_history_order;
ALTER TABLE order_status_history
  ADD CONSTRAINT fk_order_history_order FOREIGN KEY (order_id)
  REFERENCES orders (id) ON DELETE RESTRICT;

ALTER TABLE coupon_usages DROP FOREIGN KEY fk_coupon_usages_order;
ALTER TABLE coupon_usages
  ADD CONSTRAINT fk_coupon_usages_order FOREIGN KEY (order_id)
  REFERENCES orders (id) ON DELETE RESTRICT;