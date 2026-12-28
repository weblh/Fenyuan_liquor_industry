-- 调拨入仓字段 + 盘点说明索引（库存关联深化）
USE Fenyuan_liquor_industry;

SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'warehouse_to_id'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill ADD COLUMN warehouse_to_id BIGINT DEFAULT NULL COMMENT ''调拨入仓ID'' AFTER warehouse_name',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'warehouse_to_name'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill ADD COLUMN warehouse_to_name VARCHAR(100) DEFAULT NULL COMMENT ''调拨入仓'' AFTER warehouse_to_id',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
