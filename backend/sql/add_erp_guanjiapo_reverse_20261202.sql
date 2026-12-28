-- 管家婆全量逆向：主数据 + 统一单据 + 往来 + 菜单
-- mysql ... < backend/sql/add_erp_guanjiapo_reverse_20261202.sql

USE Fenyuan_liquor_industry;

CREATE TABLE IF NOT EXISTS erp_partner (
    id             BIGINT PRIMARY KEY AUTO_INCREMENT,
    partner_code   VARCHAR(64)  DEFAULT NULL,
    partner_name   VARCHAR(200) NOT NULL,
    partner_type   VARCHAR(16)  NOT NULL DEFAULT 'CUSTOMER' COMMENT 'CUSTOMER/SUPPLIER/BOTH',
    contact_name   VARCHAR(100) DEFAULT NULL,
    phone          VARCHAR(50)  DEFAULT NULL,
    address        VARCHAR(255) DEFAULT NULL,
    province       VARCHAR(50)  DEFAULT NULL,
    source_mark    VARCHAR(128) DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by      BIGINT NULL,
    create_time    DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by      BIGINT NULL,
    update_time    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag       TINYINT DEFAULT 0,
    remark         VARCHAR(255) DEFAULT NULL,
    KEY idx_partner_name (partner_name),
    KEY idx_partner_type (partner_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP客商（客户/供应商）';

CREATE TABLE IF NOT EXISTS erp_product (
    id             BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_code   VARCHAR(64)  DEFAULT NULL,
    product_name   VARCHAR(200) NOT NULL,
    spec           VARCHAR(100) DEFAULT NULL,
    unit           VARCHAR(32)  DEFAULT '件',
    series         VARCHAR(100) DEFAULT NULL,
    source_mark    VARCHAR(128) DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by      BIGINT NULL,
    create_time    DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by      BIGINT NULL,
    update_time    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag       TINYINT DEFAULT 0,
    remark         VARCHAR(255) DEFAULT NULL,
    KEY idx_product_name (product_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP存货';

CREATE TABLE IF NOT EXISTS erp_warehouse (
    id             BIGINT PRIMARY KEY AUTO_INCREMENT,
    warehouse_code VARCHAR(64)  DEFAULT NULL,
    warehouse_name VARCHAR(100) NOT NULL,
    source_mark    VARCHAR(128) DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by      BIGINT NULL,
    create_time    DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by      BIGINT NULL,
    update_time    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag       TINYINT DEFAULT 0,
    remark         VARCHAR(255) DEFAULT NULL,
    UNIQUE KEY uk_wh_name (warehouse_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP仓库';

CREATE TABLE IF NOT EXISTS erp_bill (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    bill_no          VARCHAR(64)  NOT NULL,
    bill_type        VARCHAR(32)  NOT NULL,
    bill_date        DATE         DEFAULT NULL,
    biz_period       VARCHAR(32)  DEFAULT NULL,
    partner_id       BIGINT       DEFAULT NULL,
    partner_name     VARCHAR(200) DEFAULT NULL,
    warehouse_id     BIGINT       DEFAULT NULL,
    warehouse_name   VARCHAR(100) DEFAULT NULL,
    total_qty        DECIMAL(18,4) DEFAULT 0,
    total_amount     DECIMAL(18,2) DEFAULT 0,
    status           VARCHAR(16)  NOT NULL DEFAULT 'DRAFT',
    operator_code    VARCHAR(32)  DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    cloud_org_name   VARCHAR(100) DEFAULT '临汾市航韵酒业有限公司',
    source_bill_no   VARCHAR(64)  DEFAULT NULL,
    source_mark      VARCHAR(128) DEFAULT NULL,
    ref_bill_no      VARCHAR(64)  DEFAULT NULL,
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(500) DEFAULT NULL,
    UNIQUE KEY uk_bill_no_type (bill_type, bill_no),
    KEY idx_bill_type_date (bill_type, bill_date),
    KEY idx_source_bill (bill_type, source_bill_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP统一单据头';

CREATE TABLE IF NOT EXISTS erp_bill_line (
    id             BIGINT PRIMARY KEY AUTO_INCREMENT,
    bill_id        BIGINT NOT NULL,
    line_no        INT    NOT NULL DEFAULT 1,
    product_id     BIGINT DEFAULT NULL,
    product_name   VARCHAR(200) DEFAULT NULL,
    spec           VARCHAR(100) DEFAULT NULL,
    unit           VARCHAR(32)  DEFAULT NULL,
    qty            DECIMAL(18,4) DEFAULT 0,
    price          DECIMAL(18,4) DEFAULT 0,
    amount         DECIMAL(18,2) DEFAULT 0,
    warehouse_name VARCHAR(100) DEFAULT NULL,
    remark         VARCHAR(255) DEFAULT NULL,
    KEY idx_bill_id (bill_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP统一单据行';

CREATE TABLE IF NOT EXISTS erp_arap_bill (
    id               BIGINT PRIMARY KEY AUTO_INCREMENT,
    bill_no          VARCHAR(64)  NOT NULL,
    arap_type        VARCHAR(32)  NOT NULL COMMENT 'AR_RECEIVABLE/AP_PAYABLE/AR_RECEIPT/AP_PAYMENT',
    bill_date        DATE         DEFAULT NULL,
    biz_period       VARCHAR(32)  DEFAULT NULL,
    partner_id       BIGINT       DEFAULT NULL,
    partner_name     VARCHAR(200) DEFAULT NULL,
    amount           DECIMAL(18,2) DEFAULT 0,
    settled_amount   DECIMAL(18,2) DEFAULT 0,
    balance_amount   DECIMAL(18,2) DEFAULT 0,
    status           VARCHAR(16)  NOT NULL DEFAULT 'OPEN',
    ref_bill_type    VARCHAR(32)  DEFAULT NULL,
    ref_bill_no      VARCHAR(64)  DEFAULT NULL,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_bill_no   VARCHAR(64)  DEFAULT NULL,
    source_mark      VARCHAR(128) DEFAULT NULL,
    create_by        BIGINT NULL,
    create_time      DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_by        BIGINT NULL,
    update_time      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    del_flag         TINYINT DEFAULT 0,
    remark           VARCHAR(500) DEFAULT NULL,
    UNIQUE KEY uk_arap_no_type (arap_type, bill_no),
    KEY idx_arap_partner (partner_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ERP往来单据';

INSERT INTO erp_warehouse (warehouse_code, warehouse_name, remark)
SELECT '05', '门店前厅', 'BizErpRules 默认仓'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_name='门店前厅' AND del_flag=0);

INSERT INTO erp_warehouse (warehouse_code, warehouse_name, remark)
SELECT '02', '后库', 'BizErpRules 默认仓'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_name='后库' AND del_flag=0);

INSERT INTO sys_config (name, config_key, config_value, type, group_name, status, is_system, remark)
SELECT 'ERP账套名称', 'erp.account_set_name', '广东汾源酒业有限公司', 'string', 'erp', 1, 1, '管家婆逆向账套'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_config WHERE config_key='erp.account_set_name');

INSERT INTO sys_config (name, config_key, config_value, type, group_name, status, is_system, remark)
SELECT 'ERP云主体名称', 'erp.cloud_org_name', '临汾市航韵酒业有限公司', 'string', 'erp', 1, 1, '管家婆登录公司'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_config WHERE config_key='erp.cloud_org_name');

INSERT INTO sys_config (name, config_key, config_value, type, group_name, status, is_system, remark)
SELECT 'ERP默认操作员编号', 'erp.operator_code', '00002', 'string', 'erp', 1, 1, '不含口令'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_config WHERE config_key='erp.operator_code');

-- ===== 菜单：目录 type=0，页面 type=1；ID 从 100 起 =====
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 100, 0, '采购管理', '/purchase', NULL, NULL, 0, 'ShoppingOutlined', 20, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=100);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 101, 100, '采购工作台', '/purchase/workbench', 'erp/purchase/workbench', 'erp:purchase:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=101);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 102, 100, '请购单', '/purchase/req', 'erp/bill/index', 'erp:bill:list', 1, 'FileAddOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=102);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 103, 100, '采购订单', '/purchase/order', 'erp/bill/index', 'erp:bill:list', 1, 'FileTextOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=103);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 104, 100, '估价入库单', '/purchase/est-in', 'erp/bill/index', 'erp:bill:list', 1, 'InboxOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=104);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 105, 100, '采购单', '/purchase/bill', 'erp/bill/index', 'erp:bill:list', 1, 'ProfileOutlined', 5, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=105);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 106, 100, '采购退货单', '/purchase/return', 'erp/bill/index', 'erp:bill:list', 1, 'RollbackOutlined', 6, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=106);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 107, 100, '采购开票', '/purchase/invoice', 'erp/bill/index', 'erp:bill:list', 1, 'AuditOutlined', 7, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=107);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 108, 100, '购销费用单', '/purchase/trade-fee', 'erp/bill/index', 'erp:bill:list', 1, 'AccountBookOutlined', 8, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=108);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 109, 100, '采购费用分配单', '/purchase/fee-alloc', 'erp/bill/index', 'erp:bill:list', 1, 'PartitionOutlined', 9, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=109);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 110, 0, '销售管理', '/sales', NULL, NULL, 0, 'ShopOutlined', 21, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=110);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 111, 110, '销售工作台', '/sales/workbench', 'erp/sales/workbench', 'erp:sales:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=111);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 112, 110, '销售订单', '/sales/order', 'erp/bill/index', 'erp:bill:list', 1, 'FileTextOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=112);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 113, 110, '销售单', '/sales/bill', 'erp/bill/index', 'erp:bill:list', 1, 'ShoppingCartOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=113);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 114, 110, '销售退货单', '/sales/return', 'erp/bill/index', 'erp:bill:list', 1, 'RollbackOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=114);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 120, 0, '库存单据', '/stock', NULL, NULL, 0, 'DatabaseOutlined', 22, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=120);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 121, 120, '库存工作台', '/stock/workbench', 'erp/stock/workbench', 'erp:stock:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=121);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 122, 120, '其它入库单', '/stock/in', 'erp/bill/index', 'erp:bill:list', 1, 'LoginOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=122);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 123, 120, '其它出库单', '/stock/out', 'erp/bill/index', 'erp:bill:list', 1, 'LogoutOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=123);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 124, 120, '盘点单', '/stock/check', 'erp/bill/index', 'erp:bill:list', 1, 'DiffOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=124);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 130, 0, '往来管理', '/arap', NULL, NULL, 0, 'TransactionOutlined', 23, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=130);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 131, 130, '往来工作台', '/arap/workbench', 'erp/arap/workbench', 'erp:arap:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=131);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 132, 130, '应收款', '/arap/receivable', 'erp/arap/index', 'erp:arap:list', 1, 'RiseOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=132);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 133, 130, '应付款', '/arap/payable', 'erp/arap/index', 'erp:arap:list', 1, 'FallOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=133);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 134, 130, '收款单', '/arap/receipt', 'erp/arap/index', 'erp:arap:list', 1, 'PayCircleOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=134);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 135, 130, '付款单', '/arap/payment', 'erp/arap/index', 'erp:arap:list', 1, 'MoneyCollectOutlined', 5, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=135);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 140, 0, '基础资料', '/base', NULL, NULL, 0, 'ClusterOutlined', 19, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=140);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 141, 140, '客商档案', '/base/partner', 'erp/base/partner', 'erp:partner:list', 1, 'TeamOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=141);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 142, 140, '存货档案', '/base/product', 'erp/base/product', 'erp:product:list', 1, 'TagsOutlined', 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=142);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 143, 140, '仓库档案', '/base/warehouse', 'erp/base/warehouse', 'erp:warehouse:list', 1, 'HomeOutlined', 3, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=143);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 144, 140, '账套上下文', '/base/account-context', 'erp/base/accountContext', 'erp:context:list', 1, 'BankOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=144);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 150, 0, '仓配管理', '/wms', NULL, NULL, 0, 'CarOutlined', 24, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=150);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 151, 150, '仓配工作台', '/wms/workbench', 'erp/placeholder/index', 'erp:wms:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=151);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 160, 0, '营销管理', '/marketing', NULL, NULL, 0, 'FundOutlined', 25, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=160);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 161, 160, '营销工作台', '/marketing/workbench', 'erp/placeholder/index', 'erp:marketing:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=161);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 170, 0, '费用管理', '/expense', NULL, NULL, 0, 'MoneyCollectOutlined', 26, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=170);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 171, 170, '费用工作台', '/expense/workbench', 'erp/placeholder/index', 'erp:expense:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=171);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 180, 0, '项目管理', '/project', NULL, NULL, 0, 'ProjectOutlined', 27, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=180);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 181, 180, '项目工作台', '/project/workbench', 'erp/placeholder/index', 'erp:project:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=181);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 190, 0, '人事管理', '/hr', NULL, NULL, 0, 'IdcardOutlined', 28, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=190);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 191, 190, '人事工作台', '/hr/workbench', 'erp/placeholder/index', 'erp:hr:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=191);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 200, 0, '资产管理', '/asset', NULL, NULL, 0, 'PropertySafetyOutlined', 29, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=200);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 201, 200, '资产工作台', '/asset/workbench', 'erp/placeholder/index', 'erp:asset:list', 1, 'AppstoreOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=201);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 210, 0, '总账说明', '/ledger', NULL, NULL, 0, 'BookOutlined', 30, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=210);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 211, 210, '总账走金蝶', '/ledger/kingdee', 'erp/placeholder/index', 'erp:ledger:list', 1, 'CloudOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=211);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 220, 0, '出纳说明', '/cashier', NULL, NULL, 0, 'WalletOutlined', 31, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=220);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 221, 220, '出纳走金蝶', '/cashier/kingdee', 'erp/placeholder/index', 'erp:cashier:list', 1, 'BankOutlined', 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=221);

-- 按钮权限（type=2）
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 230, 141, '新增', NULL, NULL, 'erp:partner:add', 2, NULL, 1, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=230);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 231, 141, '编辑', NULL, NULL, 'erp:partner:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=231);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 232, 141, '删除', NULL, NULL, 'erp:partner:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=232);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 233, 142, '新增', NULL, NULL, 'erp:product:add', 2, NULL, 1, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=233);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 234, 142, '编辑', NULL, NULL, 'erp:product:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=234);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 235, 142, '删除', NULL, NULL, 'erp:product:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=235);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 236, 143, '新增', NULL, NULL, 'erp:warehouse:add', 2, NULL, 1, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=236);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 237, 143, '编辑', NULL, NULL, 'erp:warehouse:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=237);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 238, 143, '删除', NULL, NULL, 'erp:warehouse:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=238);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 239, 103, '新增', NULL, NULL, 'erp:bill:add', 2, NULL, 1, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=239);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 240, 103, '编辑', NULL, NULL, 'erp:bill:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=240);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 241, 103, '删除', NULL, NULL, 'erp:bill:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=241);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 242, 132, '新增', NULL, NULL, 'erp:arap:add', 2, NULL, 1, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=242);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 243, 132, '编辑', NULL, NULL, 'erp:arap:edit', 2, NULL, 2, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=243);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 244, 132, '删除', NULL, NULL, 'erp:arap:delete', 2, NULL, 3, 1, 1, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=244);

-- 授权给 admin 角色
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id BETWEEN 100 AND 244
  AND EXISTS (SELECT 1 FROM sys_role WHERE id=1)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id=1 AND rm.menu_id=m.id);
