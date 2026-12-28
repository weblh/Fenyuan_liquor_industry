-- ERP 表关联补强：上下游、行仓、库存台账/余额、索引
-- mysql ... < backend/sql/add_erp_relations_20261202.sql

USE Fenyuan_liquor_industry;

-- 单据头：上游类型 + 上游主键（与 ref_bill_no 并存，便于跳转）
SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'ref_bill_type'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill ADD COLUMN ref_bill_type VARCHAR(32) DEFAULT NULL COMMENT ''上游单据类型'' AFTER ref_bill_no',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'ref_bill_id'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill ADD COLUMN ref_bill_id BIGINT DEFAULT NULL COMMENT ''上游单据ID'' AFTER ref_bill_type',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND INDEX_NAME = 'idx_bill_partner'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_bill ADD KEY idx_bill_partner (partner_id)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND INDEX_NAME = 'idx_bill_warehouse'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_bill ADD KEY idx_bill_warehouse (warehouse_id)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND INDEX_NAME = 'idx_bill_ref'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_bill ADD KEY idx_bill_ref (ref_bill_type, ref_bill_no)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 单据行：仓库 ID
SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill_line' AND COLUMN_NAME = 'warehouse_id'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill_line ADD COLUMN warehouse_id BIGINT DEFAULT NULL AFTER amount',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill_line' AND INDEX_NAME = 'idx_line_product'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_bill_line ADD KEY idx_line_product (product_id)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 往来：勾稽索引
SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_arap_bill' AND INDEX_NAME = 'idx_arap_ref'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_arap_bill ADD KEY idx_arap_ref (ref_bill_type, ref_bill_no)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx := (
  SELECT COUNT(*) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_arap_bill' AND INDEX_NAME = 'idx_arap_partner_id'
);
SET @sql := IF(@idx = 0, 'ALTER TABLE erp_arap_bill ADD KEY idx_arap_partner_id (partner_id)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 库存余额（由过账台账汇总；与 biz_inventory 看板快照分离）
CREATE TABLE IF NOT EXISTS erp_stock_balance (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_id       BIGINT       DEFAULT NULL,
    product_name     VARCHAR(200) NOT NULL,
    warehouse_id     BIGINT       DEFAULT NULL,
    warehouse_name   VARCHAR(100) NOT NULL DEFAULT '',
    qty              DECIMAL(18,4) NOT NULL DEFAULT 0,
    amount           DECIMAL(18,2) NOT NULL DEFAULT 0,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_stock_bal (product_name, warehouse_name, account_set_name),
    KEY idx_stock_product (product_id),
    KEY idx_stock_warehouse (warehouse_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP库存余额（过账汇总）';

-- 库存台账（过账产生；作废冲销）
CREATE TABLE IF NOT EXISTS erp_stock_ledger (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    bill_id          BIGINT       NOT NULL,
    bill_no          VARCHAR(64)  NOT NULL,
    bill_type        VARCHAR(32)  NOT NULL,
    bill_line_id     BIGINT       DEFAULT NULL,
    bill_date        DATE         DEFAULT NULL,
    partner_id       BIGINT       DEFAULT NULL,
    partner_name     VARCHAR(200) DEFAULT NULL,
    product_id       BIGINT       DEFAULT NULL,
    product_name     VARCHAR(200) NOT NULL,
    warehouse_id     BIGINT       DEFAULT NULL,
    warehouse_name   VARCHAR(100) DEFAULT NULL,
    qty_delta        DECIMAL(18,4) NOT NULL DEFAULT 0 COMMENT '入库为正，出库为负',
    amount_delta     DECIMAL(18,2) NOT NULL DEFAULT 0,
    direction        VARCHAR(8)   NOT NULL COMMENT 'IN/OUT',
    status           VARCHAR(16)  NOT NULL DEFAULT 'POSTED' COMMENT 'POSTED/VOID',
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    KEY idx_ledger_bill (bill_id),
    KEY idx_ledger_product (product_id, warehouse_name),
    KEY idx_ledger_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP库存台账（单据过账流水）';
