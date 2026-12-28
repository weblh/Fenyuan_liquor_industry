-- H2 / 本地开发：ERP 逆向核心表（与 MySQL 增量脚本对齐的精简版）
-- 生产请执行 backend/sql/add_erp_*.sql

CREATE TABLE IF NOT EXISTS erp_partner (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    partner_code VARCHAR(64),
    partner_name VARCHAR(200) NOT NULL,
    partner_type VARCHAR(16) DEFAULT 'CUSTOMER',
    contact_name VARCHAR(100),
    phone VARCHAR(50),
    address VARCHAR(255),
    province VARCHAR(50),
    source_mark VARCHAR(128),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_product (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(64),
    product_name VARCHAR(200) NOT NULL,
    spec VARCHAR(100),
    unit VARCHAR(32) DEFAULT '件',
    aux_unit1 VARCHAR(32),
    unit_rate1 DECIMAL(18,6),
    series VARCHAR(100),
    source_mark VARCHAR(128),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_warehouse (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    warehouse_code VARCHAR(64),
    warehouse_name VARCHAR(100) NOT NULL,
    source_mark VARCHAR(128),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_bill (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bill_no VARCHAR(64) NOT NULL,
    bill_type VARCHAR(32) NOT NULL,
    bill_date DATE,
    biz_period VARCHAR(32),
    partner_id BIGINT,
    partner_name VARCHAR(200),
    warehouse_id BIGINT,
    warehouse_name VARCHAR(100),
    warehouse_to_id BIGINT,
    warehouse_to_name VARCHAR(100),
    total_qty DECIMAL(18,4) DEFAULT 0,
    total_amount DECIMAL(18,2) DEFAULT 0,
    status VARCHAR(16) DEFAULT 'DRAFT',
    operator_code VARCHAR(32),
    settle_method_code VARCHAR(64),
    settle_method_name VARCHAR(100),
    dept_name VARCHAR(100),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',

    cloud_org_name VARCHAR(100) DEFAULT '临汾市航韵酒业有限公司',
    source_bill_no VARCHAR(64),
    source_mark VARCHAR(128),
    ref_bill_no VARCHAR(64),
    ref_bill_type VARCHAR(32),
    ref_bill_id BIGINT,
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(500),
    kingdee_voucher_no VARCHAR(64)
);

CREATE TABLE IF NOT EXISTS erp_bill_line (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bill_id BIGINT NOT NULL,
    line_no INT DEFAULT 1,
    product_id BIGINT,
    product_name VARCHAR(200),
    spec VARCHAR(100),
    unit VARCHAR(32),
    qty DECIMAL(18,4) DEFAULT 0,
    price DECIMAL(18,4) DEFAULT 0,
    amount DECIMAL(18,2) DEFAULT 0,
    warehouse_id BIGINT,
    warehouse_name VARCHAR(100),
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_arap_bill (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bill_no VARCHAR(64) NOT NULL,
    arap_type VARCHAR(32) NOT NULL,
    bill_date DATE,
    biz_period VARCHAR(32),
    partner_id BIGINT,
    partner_name VARCHAR(200),
    amount DECIMAL(18,2) DEFAULT 0,
    settled_amount DECIMAL(18,2) DEFAULT 0,
    balance_amount DECIMAL(18,2) DEFAULT 0,
    status VARCHAR(16) DEFAULT 'OPEN',
    ref_bill_type VARCHAR(32),
    ref_bill_no VARCHAR(64),
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_bill_no VARCHAR(64),
    source_mark VARCHAR(128),
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS erp_stock_balance (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT,
    product_name VARCHAR(200) NOT NULL,
    warehouse_id BIGINT,
    warehouse_name VARCHAR(100) DEFAULT '',
    qty DECIMAL(18,4) DEFAULT 0,
    amount DECIMAL(18,2) DEFAULT 0,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS erp_stock_ledger (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    bill_id BIGINT NOT NULL,
    bill_no VARCHAR(64) NOT NULL,
    bill_type VARCHAR(32) NOT NULL,
    bill_line_id BIGINT,
    bill_date DATE,
    partner_id BIGINT,
    partner_name VARCHAR(200),
    product_id BIGINT,
    product_name VARCHAR(200) NOT NULL,
    warehouse_id BIGINT,
    warehouse_name VARCHAR(100),
    qty_delta DECIMAL(18,4) DEFAULT 0,
    amount_delta DECIMAL(18,2) DEFAULT 0,
    direction VARCHAR(8) NOT NULL,
    status VARCHAR(16) DEFAULT 'POSTED',
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS erp_project (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    project_code VARCHAR(64),
    project_name VARCHAR(200) NOT NULL,
    status VARCHAR(16) DEFAULT 'OPEN',
    owner_name VARCHAR(100),
    partner_id BIGINT,
    partner_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_amount DECIMAL(18,2) DEFAULT 0,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark VARCHAR(128),
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(500)
);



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

CREATE TABLE IF NOT EXISTS erp_employee (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    emp_code VARCHAR(64),
    emp_name VARCHAR(100) NOT NULL,
    dept_name VARCHAR(100),
    title_name VARCHAR(100),
    phone VARCHAR(50),
    status VARCHAR(16) DEFAULT 'ACTIVE',
    hire_date DATE,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark VARCHAR(128),
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS sys_dict_type (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    code VARCHAR(50) NOT NULL,
    status INT DEFAULT 1,
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS sys_dict_data (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    dict_type_id BIGINT NOT NULL,
    label VARCHAR(100) NOT NULL,
    value VARCHAR(100) NOT NULL,
    sort INT DEFAULT 0,
    status INT DEFAULT 1,
    is_default INT DEFAULT 0,
    css_class VARCHAR(50),
    list_class VARCHAR(50),
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_common_remark (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    remark_code VARCHAR(64),
    content VARCHAR(200) NOT NULL,
    query_code VARCHAR(64),
    category VARCHAR(64) DEFAULT '常用批示语',
    sort INT DEFAULT 0,
    status INT DEFAULT 1,
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS erp_asset (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    asset_code VARCHAR(64),
    asset_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    warehouse_name VARCHAR(100),
    qty DECIMAL(18,4) DEFAULT 1,
    original_value DECIMAL(18,2) DEFAULT 0,
    status VARCHAR(16) DEFAULT 'IN_USE',
    account_set_name VARCHAR(100) DEFAULT '广东汾源酒业有限公司',
    source_mark VARCHAR(128),
    create_by BIGINT,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_by BIGINT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    del_flag INT DEFAULT 0,
    remark VARCHAR(500)
);
