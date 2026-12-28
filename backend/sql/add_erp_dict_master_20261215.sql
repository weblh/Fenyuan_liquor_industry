-- FYL 基础字典：结算方式、存货售价 + 采购单结算方式字段 + 菜单
CREATE TABLE IF NOT EXISTS erp_settle_method (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    method_code VARCHAR(64),
    method_name VARCHAR(100) NOT NULL,
    mnemonic VARCHAR(64),
    status INT DEFAULT 1,
    source_mark VARCHAR(128),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_product_price (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(64) NOT NULL,
    product_name VARCHAR(200),
    unit VARCHAR(32),
    retail_price DECIMAL(18,4),
    min_price DECIMAL(18,4),
    wholesale_price1 DECIMAL(18,4),
    wholesale_price2 DECIMAL(18,4),
    wholesale_price3 DECIMAL(18,4),
    wholesale_price4 DECIMAL(18,4),
    wholesale_price5 DECIMAL(18,4),
    last_purchase_price DECIMAL(18,4),
    last_sale_price DECIMAL(18,4),
    ref_cost DECIMAL(18,4),
    avg_cost DECIMAL(18,4),
    source_mark VARCHAR(128),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

SET @col_exists := (
  SELECT COUNT(1) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'settle_method_code'
);
SET @sql := IF(@col_exists = 0,
  'ALTER TABLE erp_bill ADD COLUMN settle_method_code VARCHAR(64) NULL COMMENT ''结算方式编码'' AFTER operator_code',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @col_exists := (
  SELECT COUNT(1) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'settle_method_name'
);
SET @sql := IF(@col_exists = 0,
  'ALTER TABLE erp_bill ADD COLUMN settle_method_name VARCHAR(100) NULL COMMENT ''结算方式名称'' AFTER settle_method_code',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 149, 140, '结算方式', '/base/settle-method', 'erp/base/settleMethod', 'erp:settle:list', 1, 'PayCircleOutlined', 7, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 149);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 812, 149, '新增', NULL, NULL, 'erp:settle:add', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 812);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 813, 149, '编辑', NULL, NULL, 'erp:settle:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 813);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 814, 149, '删除', NULL, NULL, 'erp:settle:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 814);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 150, 140, '存货售价', '/base/product-price', 'erp/base/productPrice', 'erp:price:list', 1, 'MoneyCollectOutlined', 8, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 150);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 815, 150, '新增', NULL, NULL, 'erp:price:add', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 815);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 816, 150, '编辑', NULL, NULL, 'erp:price:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 816);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 817, 150, '删除', NULL, NULL, 'erp:price:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 817);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id IN (149, 812, 813, 814, 150, 815, 816, 817)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id = 1 AND rm.menu_id = m.id);
