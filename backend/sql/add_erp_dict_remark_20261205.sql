-- 字典（计量单位等）+ 常用摘要主档 + 采购单部门字段 + 菜单
-- mysql ... < backend/sql/add_erp_dict_remark_20261205.sql

USE Fenyuan_liquor_industry;

CREATE TABLE IF NOT EXISTS sys_dict_type (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '字典类型ID',
    name        VARCHAR(50)  NOT NULL COMMENT '字典名称',
    code        VARCHAR(50)  NOT NULL COMMENT '字典编码',
    status      TINYINT DEFAULT 1 COMMENT '0禁用 1启用',
    create_by   BIGINT NULL,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by   BIGINT NULL,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag    TINYINT DEFAULT 0,
    remark      VARCHAR(255) DEFAULT NULL,
    UNIQUE KEY uk_dict_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='字典类型';

CREATE TABLE IF NOT EXISTS sys_dict_data (
    id           BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '字典数据ID',
    dict_type_id BIGINT NOT NULL COMMENT '字典类型ID',
    label        VARCHAR(100) NOT NULL COMMENT '标签',
    value        VARCHAR(100) NOT NULL COMMENT '值',
    sort         INT DEFAULT 0,
    status       TINYINT DEFAULT 1,
    is_default   TINYINT DEFAULT 0,
    css_class    VARCHAR(50) DEFAULT NULL,
    list_class   VARCHAR(50) DEFAULT NULL,
    create_by    BIGINT NULL,
    create_time  DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by    BIGINT NULL,
    update_time  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag     TINYINT DEFAULT 0,
    remark       VARCHAR(255) DEFAULT NULL,
    KEY idx_dict_type_id (dict_type_id),
    KEY idx_dict_sort (sort)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='字典数据';

CREATE TABLE IF NOT EXISTS erp_common_remark (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    remark_code      VARCHAR(64)  DEFAULT NULL COMMENT '编码',
    content          VARCHAR(200) NOT NULL COMMENT '摘要内容',
    query_code       VARCHAR(64)  DEFAULT NULL COMMENT '查询码',
    category         VARCHAR(64)  DEFAULT '常用批示语' COMMENT '摘要类别',
    sort             INT DEFAULT 0,
    status           TINYINT DEFAULT 1,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(255) DEFAULT NULL,
    KEY idx_remark_category (category),
    KEY idx_remark_content (content)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='常用摘要';

-- 采购单头：部门（管家婆字段）
SET @col_exists := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'erp_bill' AND COLUMN_NAME = 'dept_name'
);
SET @sql := IF(@col_exists = 0,
  'ALTER TABLE erp_bill ADD COLUMN dept_name VARCHAR(100) DEFAULT NULL COMMENT ''部门'' AFTER operator_code',
  'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 种子：计量单位字典
INSERT INTO sys_dict_type (name, code, status, remark)
SELECT '计量单位', 'erp_unit', 1, '存货/单据行单位'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_dict_type WHERE code = 'erp_unit' AND del_flag = 0);

INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '件', '件', 1, 1, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '件' AND d.del_flag = 0);

INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '盒', '盒', 2, 0, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '盒' AND d.del_flag = 0);

INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '瓶', '瓶', 3, 0, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '瓶' AND d.del_flag = 0);

INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '箱', '箱', 4, 0, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '箱' AND d.del_flag = 0);

INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '坛', '坛', 5, 0, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '坛' AND d.del_flag = 0);

-- 种子：常用摘要
INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT '01', '赊购采购产品', 'SGCG', '常用批示语', 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '赊购采购产品' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT '02', '现金采购产品', 'XJCG', '常用批示语', 2, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '现金采购产品' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT '03', '现金销售产品', 'XJXS', '凭证摘要', 3, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '现金销售产品' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT '04', '银行取现', 'YHQX', '凭证摘要', 4, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '银行取现' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT '05', '支付水电费', 'ZFSF', '凭证摘要', 5, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '支付水电费' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H01', '采购入库', 'CGRK', '行摘要', 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '采购入库' AND category = '行摘要' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H02', '补货', 'BH', '行摘要', 2, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '补货' AND category = '行摘要' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H03', '赠品', 'ZP', '行摘要', 3, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '赠品' AND category = '行摘要' AND del_flag = 0);

-- 菜单：字典管理（系统管理下）
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 45, 1, '字典管理', '/system/dict', 'system/dict/index', 'system:dict:list', 1, 'BookOutlined', 5, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 45);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 450, 45, '新增字典', NULL, NULL, 'system:dict:add', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 450);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 451, 45, '编辑字典', NULL, NULL, 'system:dict:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 451);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 452, 45, '删除字典', NULL, NULL, 'system:dict:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 452);

-- 菜单：常用摘要（基础设置下）
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 147, 140, '常用摘要', '/base/remark', 'erp/base/remark', 'erp:remark:list', 1, 'FileTextOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 147);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 250, 147, '新增', NULL, NULL, 'erp:remark:add', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 250);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 251, 147, '编辑', NULL, NULL, 'erp:remark:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 251);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 252, 147, '删除', NULL, NULL, 'erp:remark:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 252);

-- 菜单：行摘要（基础设置下，独立维护）
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 148, 140, '行摘要', '/base/line-remark', 'erp/base/lineRemark', 'erp:remark:list', 1, 'FormOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 148);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id IN (45, 450, 451, 452, 147, 250, 251, 252, 148)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id = 1 AND rm.menu_id = m.id);
