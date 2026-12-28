-- 钉钉免登：sys_user 绑定钉钉 userid
-- mysql ... < backend/sql/add_dingtalk_login_allowlist_20261210.sql

USE fenyuan_liquor_industry;

SET @col_exists := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'sys_user'
      AND COLUMN_NAME = 'ding_user_id'
);

SET @sql := IF(
    @col_exists = 0,
    'ALTER TABLE sys_user ADD COLUMN ding_user_id VARCHAR(64) DEFAULT NULL COMMENT ''钉钉userid'' AFTER is_admin, ADD UNIQUE KEY uk_ding_user_id (ding_user_id)',
    'SELECT ''ding_user_id already exists'' AS info'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
