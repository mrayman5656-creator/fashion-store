USE fashion_store;
SET NAMES utf8mb4;

INSERT IGNORE INTO roles (slug, name_ar, name_en, is_system) VALUES
  ('super_admin',      'المدير الرئيسي',     'Super Admin',      1),
  ('products_manager', 'مدير المنتجات',      'Products Manager', 1),
  ('orders_officer',   'مسؤول الطلبات',      'Orders Officer',   1),
  ('support_officer',  'مسؤول خدمة العملاء', 'Support Officer',  1);