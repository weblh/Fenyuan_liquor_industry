-- S7 项目/人事/资产主档 + S8 金蝶凭证号字段 + 菜单细化
USE Fenyuan_liquor_industry;

CREATE TABLE IF NOT EXISTS erp_project (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    project_code     VARCHAR(64)  DEFAULT NULL,
    project_name     VARCHAR(200) NOT NULL,
    status           VARCHAR(16)  NOT NULL DEFAULT 'OPEN' COMMENT 'OPEN/DONE/VOID',
    owner_name       VARCHAR(100) DEFAULT NULL,
    partner_id       BIGINT       DEFAULT NULL,
    partner_name     VARCHAR(200) DEFAULT NULL,
    start_date       DATE         DEFAULT NULL,
    end_date         DATE         DEFAULT NULL,
    budget_amount    DECIMAL(18,2) DEFAULT 0,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark      VARCHAR(128) DEFAULT NULL,
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(500) DEFAULT NULL,
    KEY idx_project_name (project_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP项目（管家婆项目管理逆向主档）';

CREATE TABLE IF NOT EXISTS erp_employee (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    emp_code         VARCHAR(64)  DEFAULT NULL,
    emp_name         VARCHAR(100) NOT NULL,
    dept_name        VARCHAR(100) DEFAULT NULL,
    title_name       VARCHAR(100) DEFAULT NULL,
    phone            VARCHAR(50)  DEFAULT NULL,
    status           VARCHAR(16)  NOT NULL DEFAULT 'ACTIVE' COMMENT 'ACTIVE/LEAVE',
    hire_date        DATE         DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark      VARCHAR(128) DEFAULT NULL,
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(500) DEFAULT NULL,
    KEY idx_emp_name (emp_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP人事员工（管家婆人事逆向主档）';

CREATE TABLE IF NOT EXISTS erp_asset (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    asset_code       VARCHAR(64)  DEFAULT NULL,
    asset_name       VARCHAR(200) NOT NULL,
    category         VARCHAR(100) DEFAULT NULL,
    warehouse_name   VARCHAR(100) DEFAULT NULL,
    qty              DECIMAL(18,4) DEFAULT 1,
    original_value   DECIMAL(18,2) DEFAULT 0,
    status           VARCHAR(16)  NOT NULL DEFAULT 'IN_USE' COMMENT 'IN_USE/IDLE/SCRAP',
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark      VARCHAR(128) DEFAULT NULL,
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(500) DEFAULT NULL,
    KEY idx_asset_name (asset_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP资产（管家婆资产逆向主档）';

SET @col := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'kingdee_voucher_no'
);
SET @sql := IF(@col = 0,
  'ALTER TABLE erp_bill ADD COLUMN kingdee_voucher_no VARCHAR(64) DEFAULT NULL COMMENT ''金蝶凭证号（S8衔接，不反写管家婆）'' AFTER remark',
  'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 子菜单：主档页
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 182, 180, '项目档案', '/project/list', 'erp/project/list', 'erp:project:list', 1, 'ProjectOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=182);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 192, 190, '员工档案', '/hr/list', 'erp/hr/list', 'erp:hr:list', 1, 'IdcardOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=192);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 202, 200, '资产档案', '/asset/list', 'erp/asset/list', 'erp:asset:list', 1, 'PropertySafetyOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=202);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 212, 210, '出纳走金蝶', '/cashier/kingdee', 'erp/ledger/kingdee', 'erp:ledger:list', 1, 'WalletOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=212);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id IN (182, 192, 202, 212)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id=1 AND rm.menu_id=m.id);
