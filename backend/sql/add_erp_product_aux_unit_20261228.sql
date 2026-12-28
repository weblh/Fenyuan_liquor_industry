-- 存货辅助单位与换算（FYL 旧导出：存货辅助单位1 / 存货单位关系1）
-- 口径：1 辅助单位1 = unit_rate1 × 基本单位（如 1件=6盒）

SET @col := (
  SELECT COUNT(1) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_product' AND COLUMN_NAME = 'aux_unit1'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_product ADD COLUMN aux_unit1 VARCHAR(32) NULL COMMENT ''辅助单位1'' AFTER unit',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @col := (
  SELECT COUNT(1) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_product' AND COLUMN_NAME = 'unit_rate1'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_product ADD COLUMN unit_rate1 DECIMAL(18,6) NULL COMMENT ''单位关系1：1辅助单位1=unit_rate1基本单位'' AFTER aux_unit1',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
