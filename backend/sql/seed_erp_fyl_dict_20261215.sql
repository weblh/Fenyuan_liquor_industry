-- FYL old dict seed (local only, no write-back)
-- source_mark = [GJP:FYL-OLD]

-- settle
INSERT INTO erp_settle_method (method_code, method_name, mnemonic, source_mark, account_set_name, del_flag, remark)
SELECT '01', '汇兑', 'hd', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_settle_method WHERE method_code='01' AND del_flag=0);
INSERT INTO erp_settle_method (method_code, method_name, mnemonic, source_mark, account_set_name, del_flag, remark)
SELECT '02', '汇票', 'hp', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_settle_method WHERE method_code='02' AND del_flag=0);
INSERT INTO erp_settle_method (method_code, method_name, mnemonic, source_mark, account_set_name, del_flag, remark)
SELECT '03', '支票', 'zp', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_settle_method WHERE method_code='03' AND del_flag=0);
INSERT INTO erp_settle_method (method_code, method_name, mnemonic, source_mark, account_set_name, del_flag, remark)
SELECT '09', '其它', 'qt', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_settle_method WHERE method_code='09' AND del_flag=0);

-- warehouse
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '01', '番禺库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:FYK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='01' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '02', '后库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:HK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='02' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '03', '花都库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:HDK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='03' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '04', '临汾库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:LFK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='04' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '05', '门店前厅', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '货架/前厅堆头/中厅堆头' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='05' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '06', '活动用酒', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:HDYJ' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='06' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '07', '顺德库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:SDK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='07' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '08', '季度品鉴', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:JDPJ' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='08' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '09', '北京库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:BJK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='09' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '10', '赠饮活动', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:ZYHD' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='10' AND del_flag=0);
INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)
SELECT '11', '二楼品鉴库', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '助记码:ELPJK' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='11' AND del_flag=0);

-- warehouse repair: soft-delete garbled names, then overwrite by code
UPDATE erp_warehouse SET del_flag=1, update_time=CURRENT_TIMESTAMP
WHERE del_flag=0 AND warehouse_name LIKE '%%?%%';
UPDATE erp_warehouse SET warehouse_name='番禺库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:FYK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='01' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '番禺库';
UPDATE erp_warehouse SET warehouse_name='后库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:HK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='02' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '后库';
UPDATE erp_warehouse SET warehouse_name='花都库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:HDK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='03' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '花都库';
UPDATE erp_warehouse SET warehouse_name='临汾库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:LFK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='04' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '临汾库';
UPDATE erp_warehouse SET warehouse_name='门店前厅', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='货架/前厅堆头/中厅堆头', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='05' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '门店前厅';
UPDATE erp_warehouse SET warehouse_name='活动用酒', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:HDYJ', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='06' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '活动用酒';
UPDATE erp_warehouse SET warehouse_name='顺德库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:SDK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='07' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '顺德库';
UPDATE erp_warehouse SET warehouse_name='季度品鉴', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:JDPJ', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='08' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '季度品鉴';
UPDATE erp_warehouse SET warehouse_name='北京库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:BJK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='09' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '北京库';
UPDATE erp_warehouse SET warehouse_name='赠饮活动', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:ZYHD', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='10' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '赠饮活动';
UPDATE erp_warehouse SET warehouse_name='二楼品鉴库', source_mark='[GJP:FYL-OLD]', account_set_name='广东汾源酒业有限公司', remark='助记码:ELPJK', update_time=CURRENT_TIMESTAMP
WHERE warehouse_code='11' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '二楼品鉴库';

-- supplier
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01001', '山西杏花村汾酒销售有限责任公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01001' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01002', '广东汾源酒业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01002' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01003', '航韵酒业', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01003' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01004', '山西鑫华庆雨商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01004' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01005', '邦文酒业', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01005' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01006', '山西日成晟商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01006' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01007', '山西优谷源酒业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01007' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01008', '汾阳市广盛源酒庄酒业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01008' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01009', '中山市山河醉商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01009' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01010', '甘肃三酉酒业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01010' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01011', '内采', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01011' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01012', '山西杏花村竹叶青产业有限责任公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01012' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01013', '深圳茅五剑汾酒业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01013' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01014', '珠海市腾盛裕商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01014' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01015', '山西优谷园', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01015' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01016', '广州世一酒业', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01016' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01017', '广州权欣鑫尚商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01017' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01018', '临汾恒泰置业有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01018' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01019', '名酒团', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01019' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01020', '广州市番禺区南村伟力酒业商行', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01020' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01021', '青花汾酒花城大道店', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01021' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01022', '广州鼎醇贸易有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01022' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01023', '窜货回购', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01023' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01024', '广东金叶', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01024' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01025', '活动品鉴', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01025' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01026', '广州兆起', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01026' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01027', '九州通医药集团股份有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01027' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01028', '山西钧太嘉合商贸有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01028' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01029', '广州天河1919', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01029' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01030', '山西广聚源电子商务有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01030' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01031', '广州汾酒办事处', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01031' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '01032', '北京中汾科技有限公司', 'SUPPLIER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_code='01032' AND del_flag=0);

-- customer
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT 'C_NOCODE_01', '佛山市林庭建筑装饰有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市林庭建筑装饰有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
UPDATE erp_partner SET partner_code='C_NOCODE_01', update_time=CURRENT_TIMESTAMP
WHERE partner_name='佛山市林庭建筑装饰有限公司' AND partner_type='CUSTOMER' AND del_flag=0
  AND (partner_code IS NULL OR partner_code='');
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '101', '山西华翔集团股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华翔集团股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '102', '中山精航智能科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中山精航智能科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '103', '广东共成设备租赁服务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东共成设备租赁服务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '104', '广州浩鲸电子商务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州浩鲸电子商务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '105', '广东煜海诚商贸有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东煜海诚商贸有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '106', '山西启航再生资源有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西启航再生资源有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '107', '广东翔泰精密机械有限公司广州分公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东翔泰精密机械有限公司广州分公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '108', '广州华翔共成实业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州华翔共成实业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '109', '山西丰驰再生资源有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西丰驰再生资源有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '110', '山西丰泰建筑工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西丰泰建筑工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '111', '临汾经济开发区安泰物业服务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾经济开发区安泰物业服务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '112', '华翔（洪洞）新能源科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='华翔（洪洞）新能源科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '113', '山西华翔轻合金科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华翔轻合金科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '114', '广东兴翔智能科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东兴翔智能科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '115', '谢丽', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='谢丽' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '116', '广东翔泰精密机械有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东翔泰精密机械有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '117', '临汾恒泰置业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾恒泰置业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '118', '装修于总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='装修于总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '119', '中铁诺德张总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁诺德张总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '120', '山西华诚再生资源有限公司', 'CUSTOMER', '', '', '山西省临汾市洪洞县洪洞经济技术开发区秦壁工业园滨河路与经三路交汇处', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华诚再生资源有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '121', '成毅', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='成毅' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '122', '鑫彩珠宝科技（广东）有限公司', 'CUSTOMER', '黎', '', '广州市番禺区东环街番禺大道北555号天安总部中心30号楼401室', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='鑫彩珠宝科技（广东）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '123', '国昱建设工程有限公司', 'CUSTOMER', '陈波', '', '山西综改示范区太原学府园区汽贸路1号科工大厦B段2、3、4、16层中想众创空间1606室', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='国昱建设工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '124', '徐振宇', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='徐振宇' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '125', '郑文生', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='郑文生' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '126', '杨总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='杨总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '127', '赵志成', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='赵志成' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '128', '广州玉金珠宝科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州玉金珠宝科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '129', '北京奥威特运动营养健康管理有限公司', 'CUSTOMER', '', '010-85276070', '北京市东城区朝阳门南小街18号楼24-25号一层C68号', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='北京奥威特运动营养健康管理有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '130', '郭永智', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='郭永智' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '131', '秦皇岛李总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='秦皇岛李总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '132', '芜湖银茂再生资源回收有限公司', 'CUSTOMER', '', '0553-5808552', '安徽省芜湖市经济技术开发区桥北工业园', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='芜湖银茂再生资源回收有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '133', '恒泰供应商', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='恒泰供应商' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '134', '临汾市百祥矿山设备有限公司', 'CUSTOMER', '单海霞', '0357-5789996', '山西省临汾市尧都区贾得乡小贾村村北', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾市百祥矿山设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '135', '博纳德集团', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='博纳德集团' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '136', '奉其奉公司', 'CUSTOMER', '徐总', '', '上海市奉贤区楚华北路2199号', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='奉其奉公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '137', '华翔（洪洞）智能科技有限公司', 'CUSTOMER', '', '0357-3933612', '山西省临汾市洪洞县洪洞经济技术开发区秦壁工业园秦壁村', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='华翔（洪洞）智能科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '138', '广州市鹏盛物业管理有限公司番禺分公司', 'CUSTOMER', '', '13316007352', '广州市番禺区南村镇汇智二路223号-1135房', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市鹏盛物业管理有限公司番禺分公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '139', '贺腾', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='贺腾' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '140', '张丹枫', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='张丹枫' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '141', '邱明华', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='邱明华' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '142', '零售', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='零售' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '143', '美福', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='美福' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '144', '马亮', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='马亮' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '145', '汪喜峰', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='汪喜峰' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '146', '临汾众德力金属加工有限公司', 'CUSTOMER', '', '0357-8293777', '洪洞县甘亭镇燕壁村（甘亭工业园第五大道）', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾众德力金属加工有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '147', '招待领用', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='招待领用' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '148', '广州康菲医疗科技有限公司', 'CUSTOMER', '余飞', '13826133380', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州康菲医疗科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '149', '佛山市顺德区埃米克润滑油有限公司', 'CUSTOMER', '', '0757-22264328', '佛山市顺德区陈村镇石洲村委会岗北工业区白陈公路石洲路段2号之三G1座办公楼首层及二层之二', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市顺德区埃米克润滑油有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '150', '山西博晖建设工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西博晖建设工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '151', '临汾鑫泰居装饰工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾鑫泰居装饰工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '152', '潘瑞瑞', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='潘瑞瑞' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '153', '双域时代（上海）计算机科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='双域时代（上海）计算机科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '154', '永利八达通', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='永利八达通' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '155', 'VIVI', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='VIVI' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '156', '珠海田总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='珠海田总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '157', '广东冠粤路桥有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东冠粤路桥有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '158', '石家庄沁朗环保设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='石家庄沁朗环保设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '159', '山西华翔集团股份有限公司北京分公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华翔集团股份有限公司北京分公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '160', '中天酒业', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中天酒业' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '161', '市场销售部', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='市场销售部' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '162', '精密供应商', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='精密供应商' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '163', '广州盛鑫工程设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州盛鑫工程设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '164', '中铁三局集团有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁三局集团有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '165', '重工供应商', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='重工供应商' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '166', '广州汾酒办事处', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州汾酒办事处' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '167', '建发天津有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='建发天津有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '168', '广东海大集团股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东海大集团股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '169', '山西华成攒碳循环科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华成攒碳循环科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '170', '北京慧创云智科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='北京慧创云智科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '171', '中铁区域公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁区域公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '172', '牟彦霖', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='牟彦霖' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '173', '张健平', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='张健平' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '174', '广东沁森律师事务所', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东沁森律师事务所' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '175', '北京君正德文化艺术有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='北京君正德文化艺术有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '176', '晋源实业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='晋源实业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '177', '广东圣特斯数控设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东圣特斯数控设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '178', '租赁协会', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='租赁协会' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '179', '中铁建投', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁建投' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '180', '中铁建工', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁建工' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '181', '广州知融资产评估有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州知融资产评估有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '182', '二楼代收', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='二楼代收' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '183', '金鼎咨询', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='金鼎咨询' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '184', '北京吉百善科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='北京吉百善科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '185', '江门海大饲料有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='江门海大饲料有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '186', '广州众力劳务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州众力劳务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '187', '山西鼎安恒新能源材料有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西鼎安恒新能源材料有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '188', '山东逆时光医疗科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山东逆时光医疗科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '189', '江苏丰尚智能科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='江苏丰尚智能科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '190', '广州正德软件有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州正德软件有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '191', '广州宾奥空调设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州宾奥空调设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '192', '广州美的运中', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州美的运中' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '193', '山东国瓷', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山东国瓷' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '194', '中铁物业', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁物业' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '195', '和益通供应链江苏有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='和益通供应链江苏有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '196', '拉扎斯网络科技（上海）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='拉扎斯网络科技（上海）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '197', '铜陵弘屹投资发展合伙企业（有限合伙）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='铜陵弘屹投资发展合伙企业（有限合伙）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '198', '山西贲钰工程装饰有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西贲钰工程装饰有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '199', '广州市旭舜贸易有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市旭舜贸易有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '200', '广州市科安工程设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市科安工程设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '201', '广州德泉企业服务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州德泉企业服务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '202', 'ZYQJX诺德品荟', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX诺德品荟' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '203', '宁波威奇尔电子有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='宁波威奇尔电子有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '204', 'ZYQJX泓盛酒业', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX泓盛酒业' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '205', 'ZYQJX恒昱商行', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX恒昱商行' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '206', 'ZYQJX荆楚美食（废）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX荆楚美食（废）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '207', '广州市高商有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市高商有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '208', '幸福湘遇餐饮有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='幸福湘遇餐饮有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '209', '山西梦佳园林绿化工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西梦佳园林绿化工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '210', '临汾市尧都区鑫荣园林有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾市尧都区鑫荣园林有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '211', '中建三局三公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中建三局三公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '212', '深圳市普天现代塑胶工业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='深圳市普天现代塑胶工业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '213', '华翔（翼城）重工装备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='华翔（翼城）重工装备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '214', '山西惠祥电梯有限公司临汾分公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西惠祥电梯有限公司临汾分公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '215', 'ZYQJX日日惠', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX日日惠' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '216', '信丰县雅尚装饰工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='信丰县雅尚装饰工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '217', 'ZYQJX广东金叶', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX广东金叶' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '218', '山西正合酒店管理有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西正合酒店管理有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '219', '山西华翔集团设备开发部', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西华翔集团设备开发部' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '220', '广东合业合一财务咨询有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东合业合一财务咨询有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '221', '山西恒实建设工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西恒实建设工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '222', '乔勇军', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='乔勇军' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '223', 'ZYQJX英红茶坊', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='ZYQJX英红茶坊' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '224', '三门峡阳光铸材有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='三门峡阳光铸材有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '225', '江门市冠达纺织科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='江门市冠达纺织科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '226', '湖南巴马茶行有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='湖南巴马茶行有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '227', '广州研创电子科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州研创电子科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '228', '航韵酒业', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='航韵酒业' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '229', '山西斯顺机械设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西斯顺机械设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '230', '广东安和盛建筑工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东安和盛建筑工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '231', '临汾经济技术开发区兴安捷消防工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾经济技术开发区兴安捷消防工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '232', '建发（天津）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='建发（天津）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '233', '华翔圣德曼（山西）汽车科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='华翔圣德曼（山西）汽车科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '234', '即时零售', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='即时零售' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '235', '和益通供应链（江苏）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='和益通供应链（江苏）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '236', '宁阳县政通建筑安装工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='宁阳县政通建筑安装工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '237', '广州市水诚空调设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市水诚空调设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '238', '广东中和建筑劳务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东中和建筑劳务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '239', '广州携程国际旅行社有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州携程国际旅行社有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '240', '大连星原建设工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='大连星原建设工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '241', '辽宁朗源环境科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='辽宁朗源环境科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '242', '北京大任国力叉车有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='北京大任国力叉车有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '243', '广州欢聚时代信息科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州欢聚时代信息科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '244', '中山市山河醉商贸有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中山市山河醉商贸有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '245', '太原市鑫荣贸易有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='太原市鑫荣贸易有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '246', '中建一局', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中建一局' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '247', '商线科技（深圳）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='商线科技（深圳）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '248', '山东济南体验店116号', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山东济南体验店116号' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '249', '山东济南郭宜涛', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山东济南郭宜涛' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '250', '广州市益豚猪业投资有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市益豚猪业投资有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '251', '临汾霞姐', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾霞姐' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '252', '河南倪总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='河南倪总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '253', '广州腾讯科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州腾讯科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '254', '广州市冠华文化传媒有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市冠华文化传媒有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '255', '华为靳总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='华为靳总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '256', '广州嘉璐电子有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州嘉璐电子有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '257', '广州广知科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州广知科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '258', '广州红乔物业管理有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州红乔物业管理有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '259', '广州亿杰时尚有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州亿杰时尚有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '260', '福建省世通经贸有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='福建省世通经贸有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '261', '沈阳中航', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='沈阳中航' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '262', '江苏国瓷泓源光电科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='江苏国瓷泓源光电科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '263', '美的集团股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='美的集团股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '264', '郑州凌达', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='郑州凌达' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '265', '合肥凌达', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='合肥凌达' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '266', '南昌海立', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='南昌海立' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '267', 'LG', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='LG' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '268', '青岛瑞智', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='青岛瑞智' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '269', '合肥美芝', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='合肥美芝' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '270', '芜湖美芝', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='芜湖美芝' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '271', '山西盛泰源特种材料科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西盛泰源特种材料科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '272', '集团精密供应商', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='集团精密供应商' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '273', '精密（赵文轶）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='精密（赵文轶）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '274', '广州星高文化传媒有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州星高文化传媒有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '275', '春节酒-汽车徐兵', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-汽车徐兵' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '276', '洪洞智能-营销部（徐璐）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='洪洞智能-营销部（徐璐）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '277', '李惠娟', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='李惠娟' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '278', '西安庆安驻厂（杨浩）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='西安庆安驻厂（杨浩）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '279', '春节酒-杨宗翰', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-杨宗翰' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '280', '春节酒-陈昊阳', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-陈昊阳' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '281', '广州佐坦弥贸易有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州佐坦弥贸易有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '282', '春节酒-赵刚', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-赵刚' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '283', '春节酒-穆誉今', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-穆誉今' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '284', '杨宗翰', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='杨宗翰' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '285', '圣德曼-郭总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='圣德曼-郭总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '286', '春节酒-刘金妮', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-刘金妮' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '287', '春节酒-黄彦霖', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-黄彦霖' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '288', '春节酒-郭勇', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-郭勇' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '289', '春节酒-商力群', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-商力群' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '290', '家电-李东东', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='家电-李东东' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '291', '春节酒-家电营销', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-家电营销' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '292', '一米居软装设计（广州）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='一米居软装设计（广州）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '293', '沃尔顿', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='沃尔顿' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '294', '广州志敏贸易', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州志敏贸易' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '295', '广州瑾禾营销咨询', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州瑾禾营销咨询' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '296', '广州瑾禾营销咨询有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州瑾禾营销咨询有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '297', '春节酒-张晓伟（精密）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-张晓伟（精密）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '298', '春节酒-单发', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-单发' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '299', '新春节酒-郭总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='新春节酒-郭总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '300', '新春节酒-景姣姣', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='新春节酒-景姣姣' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '301', '春节酒-郭安', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-郭安' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '302', '中国铁建港航局集团有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中国铁建港航局集团有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '303', '春节酒-刘涛涛', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-刘涛涛' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '304', '春节酒-赵聪', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-赵聪' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '305', '春节酒-南聪', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-南聪' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '306', '春节酒-张善源', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-张善源' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '307', '春节酒-百斯特', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-百斯特' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '308', '春节酒-韩磊', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-韩磊' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '309', '春节酒-崔露露', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-崔露露' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '310', '春节酒-刘丽', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-刘丽' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '311', '春节酒-刘春春', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-刘春春' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '312', '佛山市十月初十商贸有限责任公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市十月初十商贸有限责任公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '313', '广州权欣鑫尚商贸有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州权欣鑫尚商贸有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '314', '广州市网星信息技术有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市网星信息技术有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '315', '中梯华宇（山西）电梯工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中梯华宇（山西）电梯工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '316', '天津市亿利众合建筑材料有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='天津市亿利众合建筑材料有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '317', '临汾经济开发区尚景舒适家贸易有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾经济开发区尚景舒适家贸易有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '318', '春节酒-军工', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='春节酒-军工' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '319', '太重', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='太重' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '320', '广东禾起建工有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东禾起建工有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '321', '力康物流', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='力康物流' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '322', '周建', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='周建' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '323', '广州新奥燃气有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州新奥燃气有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '324', '沅江水', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='沅江水' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '325', '精密-天津公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='精密-天津公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '326', '海辰储能科技股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='海辰储能科技股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '327', '云南云之海电力工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='云南云之海电力工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '328', '翔泰顶账', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='翔泰顶账' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '329', '钟村程总', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='钟村程总' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '330', '广东英尼芝科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东英尼芝科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '331', '珠海立众科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='珠海立众科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '332', '山西暴风能源技术有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西暴风能源技术有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '333', '广州番禺海源水务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州番禺海源水务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '334', '广州世一酒业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州世一酒业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '335', '荆楚美食店', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='荆楚美食店' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '336', '滨涛混泥土有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='滨涛混泥土有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '337', '临汾市尧都区众友电器经销部', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾市尧都区众友电器经销部' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '338', '广州圣西科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州圣西科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '339', '广东四端律师事务所', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广东四端律师事务所' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '340', '徐州海伦哲专用车辆股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='徐州海伦哲专用车辆股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '341', '天津嘉誉堂传媒科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='天津嘉誉堂传媒科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '342', '佰食馥（上海）供应链管理有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佰食馥（上海）供应链管理有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '343', '广州华凌制冷设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州华凌制冷设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '344', '天津雍携建材有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='天津雍携建材有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '345', '京合弘盛天津信息咨询有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='京合弘盛天津信息咨询有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '346', '广州正芯装饰有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州正芯装饰有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '347', '浙江伟星商贸有限公司广州分公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='浙江伟星商贸有限公司广州分公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '348', '双文防火材料（山西）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='双文防火材料（山西）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '349', '临汾市尧都区新嘉星科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='临汾市尧都区新嘉星科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '350', '天津市鑫金发保温材料经销部', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='天津市鑫金发保温材料经销部' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '351', '山西海蓝冠科环保科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西海蓝冠科环保科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '352', '翔泰机器人工厂', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='翔泰机器人工厂' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '353', '广州鸿麒医疗科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州鸿麒医疗科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '354', '深圳爱尔创口腔技术有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='深圳爱尔创口腔技术有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '355', '楚甲院子', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='楚甲院子' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '356', '浙江天增建设集团有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='浙江天增建设集团有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '357', '天津市武清区陶禄五金产品经营部', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='天津市武清区陶禄五金产品经营部' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '358', '重庆富兰地工具有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='重庆富兰地工具有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '359', '广州市白云泵业集团有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市白云泵业集团有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '360', '佛山市金福盛酒业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市金福盛酒业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '361', '佛山市泓申装饰工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市泓申装饰工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '362', '上海曜燊建设有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='上海曜燊建设有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '363', '中铁十八局集团有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁十八局集团有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '364', '中交第四航务工程局', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中交第四航务工程局' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '365', '广州云策建筑工程服务有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州云策建筑工程服务有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '366', '欧泊1919', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='欧泊1919' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '367', '山西申智创视觉科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西申智创视觉科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '368', '广州立曦科技有限责任公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州立曦科技有限责任公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '369', '山西杰特森机电科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西杰特森机电科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '370', '迪卡侬', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='迪卡侬' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '371', '中铁十八局集团第一工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='中铁十八局集团第一工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '372', '广州市柯西机械设备有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州市柯西机械设备有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '373', '域见华舍（亚朵酒店）', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='域见华舍（亚朵酒店）' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '374', '索菲亚', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='索菲亚' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '375', '广州万众酒店管理有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州万众酒店管理有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '376', '锦瑞设计', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='锦瑞设计' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '377', '广州希音国际进出口有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州希音国际进出口有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '378', '浙江联胜新材股份有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='浙江联胜新材股份有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '379', '腾讯科技（深圳）有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='腾讯科技（深圳）有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '380', '广州垚森装饰工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州垚森装饰工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '381', '阿萌', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='阿萌' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '382', '广州睿控信息系统集成有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州睿控信息系统集成有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '383', '永恒五金建材', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='永恒五金建材' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '384', '顺德工厂深圳合资公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='顺德工厂深圳合资公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '385', '连云港中环国际物流有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='连云港中环国际物流有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '386', '广州永旭文化传媒有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州永旭文化传媒有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '387', '青花汾酒花城大道店', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='青花汾酒花城大道店' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '388', '广州沂霖机械设备租赁有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='广州沂霖机械设备租赁有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '389', '山西格力机电工程有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='山西格力机电工程有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '390', '佛山市星火物业有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='佛山市星火物业有限公司' AND partner_type='CUSTOMER' AND del_flag=0);
INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)
SELECT '391', '湖南湘能大亚科技有限公司', 'CUSTOMER', '', '', '', '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='湖南湘能大亚科技有限公司' AND partner_type='CUSTOMER' AND del_flag=0);

-- product (含辅助单位1 / 单位关系1)
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01022', '42度巴拿马20', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01022' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01022' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01026', '53度金奖20', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01026' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01026' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01029', '42度巴拿马20汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01029' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01029' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01031', '2020年头锅2.5L（鼠）', '2.5L*1坛', '坛', '件', 1.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01031' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=1.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01031' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 1.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01032', '2020年头锅5L（鼠）', '5L*1坛', '坛', '件', 1.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01032' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=1.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01032' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 1.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT '01033', '40度玫瑰10', '500ML*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='01033' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='01033' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'F058400', '青花汾酒(53度30复兴生肖蛇)', '850mLx2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='F058400' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='F058400' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0013', '53度老白汾酒10', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0013' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0013' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0023', '48度乳玻', '475ml*12瓶', '瓶', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0023' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0023' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0116', '53度蓝汾', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0116' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0116' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0156', '42度玻汾', '475ml*12瓶', '瓶', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0156' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0156' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0166', '42度醇柔', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0166' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0166' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0173', '53度封坛15', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0173' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0173' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0179', '53度醇柔', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0179' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0179' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0191', '53度玻汾', '475ml*12瓶', '瓶', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0191' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0191' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ0264', '汾酒(42度青花25)', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ0264' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ0264' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ035700', '42度青花20升级版', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ035700' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ035700' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ035800', '53度青花20升级版', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ035800' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ035800' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042200', '55度青花50', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042200' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042200' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042300', '42度巴拿马基础版汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042300' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042300' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042400', '53度巴拿马基础版汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042400' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042400' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042500', '42度巴拿马10汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042500' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042500' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042600', '53度巴拿马10汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042600' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042600' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ042800', '53度巴拿马20汾酒', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ042800' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ042800' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ043100', '53度紫砂升级版', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ043100' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ043100' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ044800', '55度青花中国装', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ044800' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ044800' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ052006', '青花汾酒(53度30复兴2024)', '150mLx5瓶x3盒', '盒', '件', 3.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ052006' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=3.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ052006' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 3.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ056304', '青花汾酒（53度 50 [2024]）', '53%VOL/100ML×12盒', '盒', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ056304' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ056304' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ056400', '53度青花30复兴生肖虎', '850ml*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ056400' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ056400' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ056900', '53度30复兴2023', '850ml*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ056900' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ056900' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ057100', '53度青花30复兴生肖兔', '850ml*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ057100' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ057100' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ057200', '汾酒（53度1924）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ057200' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ057200' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ057708', '42度青花30复兴版汾酒', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ057708' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ057708' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ057916', '53度青花30复兴版汾酒', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ057916' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ057916' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ058200', '53度青花30复兴生肖龙', '850ml*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ058200' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ058200' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'FJ066200', '青花汾酒（53度26）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='FJ066200' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='FJ066200' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'XHC111', '53度杏花村酒(X18)', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='XHC111' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='XHC111' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0100', '竹叶青酒（38度10版）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0100' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0100' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0101', '45度大玻竹', '53%VOL/100ML×12瓶', '瓶', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0101' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0101' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0102', '奔富407', '750ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0102' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0102' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0103', '奔富389', '750ML×6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0103' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0103' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0104', '竹叶青酒（42度 20版）', '42%VOL/500ML×6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0104' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0104' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0105', '竹叶青酒（38度 玻瓶）', '38%VOL/125ML×24瓶', '盒', '件', 24.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0105' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=24.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0105' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 24.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0106', '53度出口盒瓷', '500ml*12', '盒', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0106' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0106' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0107', '42度封坛15', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0107' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0107' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0108', '青花汾酒（65度 50 [2024]）', '100ml*12盒', '盒', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0108' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0108' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0109', '53度青花26（品鉴装）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0109' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0109' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0110', '42度侏罗纪汾酒光瓶', '500ml*6瓶', '瓶', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0110' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0110' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0111', '玫瑰汾酒（28度一带一路）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0111' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0111' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0112', '53度出口白瓷', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0112' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0112' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0113', '茅台15年', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0113' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0113' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0115', '青花汾酒（53度30复兴生肖马）', '850ml*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0115' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0115' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0116', '42度老白汾10', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0116' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0116' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0117', '调酒套装', '350ml*4盒', '盒', '件', 1.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0117' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=1.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0117' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 1.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0118', '53度25年君品习酒', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0118' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0118' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0119', '53度习酒1988(新装)', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0119' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0119' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0120', '茅台1935（25年）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0120' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0120' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0121', '52度五粮液', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0121' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0121' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0122', '52度剑南春', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0122' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0122' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0123', '五代青花郎', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0123' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0123' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0124', '52度泸州老窖特曲（十代）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0124' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0124' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0125', '26年茅台原件', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0125' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0125' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0126', '53度献礼版', '500ml*12瓶', '瓶', '件', 12.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0126' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=12.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0126' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 12.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0127', '汾酒（53度礼盒20）', '1.5L*2盒', '盒', '件', 2.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0127' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=2.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0127' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 2.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0128', '53度青花20(660ml)', '660ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0128' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0128' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0129', '53度老白汾10礼盒装', '475ml*2瓶*3盒', '盒', '件', 3.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0129' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=3.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0129' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 3.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0130', '53°茅台王子酒金王子', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0130' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0130' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0131', '80年代贵州大曲', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0131' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0131' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0132', '飞天茅台', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0132' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0132' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0133', '42度杏花村酒（X18）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0133' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0133' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0134', '丙午马年生肖纪念', '375ml*1瓶', '瓶', '件', 1.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0134' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=1.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0134' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 1.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0135', '赖茅传承蓝500ml', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0135' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0135' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0136', '53°十年红花郎', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0136' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0136' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0137', '十五年红花郎w', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0137' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0137' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0138', '52°水井坊臻酿八号', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0138' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0138' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0139', '五粮液50毫升', '50ML', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0139' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0139' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0140', '55度粽壹端午', '500ml*2瓶*3盒', '盒', '件', 3.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0140' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=3.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0140' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 3.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0141', '45度老白汾10', '475ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0141' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0141' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0142', '2024年头锅2.5L（龙）', '2.5L*1坛', '坛', '件', 1.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0142' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=1.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0142' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 1.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0143', '53度20福礼盒装', '500ml*2瓶*3盒', '盒', '件', 3.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0143' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=3.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0143' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 3.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0144', '青花汾酒（42度26）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0144' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0144' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0145', '名士1000ML', '1000mll*12盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0145' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0145' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0146', '53度金质20', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0146' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0146' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0147', '青花汾酒（42度26）', '500ml*6盒', '盒', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0147' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0147' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0148', '42度冰雪汾酒', '475ml*6瓶', '瓶', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0148' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0148' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);
INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)
SELECT 'ZJ0149', '25度奶油汾', '720ml*6瓶', '瓶', '件', 6.0, '', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='ZJ0149' AND del_flag=0);
UPDATE erp_product SET aux_unit1='件', unit_rate1=6.0, update_time=CURRENT_TIMESTAMP
WHERE product_code='ZJ0149' AND del_flag=0
  AND (IFNULL(aux_unit1,'') <> '件' OR IFNULL(unit_rate1,0) <> 6.0);

-- product price (unique by product_code + unit; 盒/瓶/坛 and 件 are separate rows)
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01022', '42度巴拿马20', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01022' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01022', '42度巴拿马20', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1935.0, 1935.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01022' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01026', '53度金奖20', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 392.0, NULL, 318.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01026' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01026', '53度金奖20', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1908.0, 2250.0, NULL, 1908.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01026' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01029', '42度巴拿马20汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 270.00007042, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01029' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01029', '42度巴拿马20汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1620.0, 1800.0, NULL, 1620.00042252, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01029' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01031', '2020年头锅2.5L（鼠）', '坛', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2200.0, 2900.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01031' AND unit='坛' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01031', '2020年头锅2.5L（鼠）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3000.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01031' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01032', '2020年头锅5L（鼠）', '坛', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4500.0, NULL, NULL, 4500.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01032' AND unit='坛' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01032', '2020年头锅5L（鼠）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4500.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01032' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01033', '40度玫瑰10', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 114.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01033' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT '01033', '40度玫瑰10', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 680.0, 948.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='01033' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'F058400', '青花汾酒(53度30复兴生肖蛇)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1990.0, NULL, 1700.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='F058400' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'F058400', '青花汾酒(53度30复兴生肖蛇)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3400.0, 3600.0, NULL, 3400.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='F058400' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0013', '53度老白汾酒10', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 135.0, NULL, 91.34827586, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0013' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0013', '53度老白汾酒10', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 720.0, 790.0, NULL, 548.08965516, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0013' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0023', '48度乳玻', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 68.0, NULL, 31.02246914, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0023' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0023', '48度乳玻', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 324.0, 630.0, NULL, 372.26962968, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0023' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0116', '53度蓝汾', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 132.91, NULL, 66.10593548, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0116' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0116', '53度蓝汾', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 378.0, 948.0, NULL, 396.63561288, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0116' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0156', '42度玻汾', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 23.99261614, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0156' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0156', '42度玻汾', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 423.0, 480.0, NULL, 287.91139368, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0156' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0166', '42度醇柔', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 71.6562963, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0166' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0166', '42度醇柔', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 430.0, 480.0, NULL, 429.9377778, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0166' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0173', '53度封坛15', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 205.51, NULL, 105.8992229, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0173' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0173', '53度封坛15', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 630.0, 1107.0, NULL, 635.3953374, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0173' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0179', '53度醇柔', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 75.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0179' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0179', '53度醇柔', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 324.0, 600.0, NULL, 450.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0179' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0191', '53度玻汾', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 41.47, NULL, 21.92483901, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0191' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0191', '53度玻汾', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 275.76, 516.0, NULL, 263.09806812, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0191' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0264', '汾酒(42度青花25)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 351.6, NULL, 318.76377778, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0264' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ0264', '汾酒(42度青花25)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1830.0, 1960.0, NULL, 1912.58266668, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ0264' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ035700', '42度青花20升级版', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 385.0, NULL, 374.50213115, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ035700' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ035700', '42度青花20升级版', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2070.0, 2200.0, NULL, 2247.0127869, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ035700' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ035800', '53度青花20升级版', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 316.30159046, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ035800' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ035800', '53度青花20升级版', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1594.8, 2280.0, NULL, 1897.80954276, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ035800' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042200', '55度青花50', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3500.0, NULL, 2665.77465116, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042200' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042200', '55度青花50', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 14364.0, 25000.0, NULL, 15994.64790696, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042200' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042300', '42度巴拿马基础版汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 135.0, NULL, 85.91046154, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042300' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042300', '42度巴拿马基础版汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 489.6, 800.0, NULL, 515.46276924, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042300' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042400', '53度巴拿马基础版汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 138.0, NULL, 103.81608696, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042400' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042400', '53度巴拿马基础版汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 532.8, 828.0, NULL, 622.89652176, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042400' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042500', '42度巴拿马10汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 115.0, NULL, 120.35950311, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042500' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042500', '42度巴拿马10汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 676.8, 1010.0, NULL, 722.15701866, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042500' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042600', '53度巴拿马10汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 198.0, NULL, 120.32633962, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042600' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042600', '53度巴拿马10汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 712.8, 1188.0, NULL, 721.95803772, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042600' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042800', '53度巴拿马20汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 305.0, NULL, 200.26032374, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042800' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ042800', '53度巴拿马20汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1180.8, 1820.0, NULL, 1201.56194244, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ042800' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ043100', '53度紫砂升级版', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 105.0, NULL, 77.90137255, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ043100' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ043100', '53度紫砂升级版', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 309.6, 650.0, NULL, 467.4082353, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ043100' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ044800', '55度青花中国装', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1399.0, NULL, 1076.5, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ044800' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ044800', '55度青花中国装', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6459.0, 13800.0, NULL, 6459.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ044800' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ052006', '青花汾酒(53度30复兴2024)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 970.39205882, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ052006' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ052006', '青花汾酒(53度30复兴2024)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2700.0, 4650.0, NULL, 2911.17617646, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ052006' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056304', '青花汾酒（53度 50 [2024]）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1250.0, NULL, 850.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056304' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056304', '青花汾酒（53度 50 [2024]）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10200.0, 11395.0, NULL, 10200.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056304' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056400', '53度青花30复兴生肖虎', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1700.0, NULL, 1849.58285714, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056400' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056400', '53度青花30复兴生肖虎', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3700.0, 3600.0, NULL, 3699.16571428, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056400' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056900', '53度30复兴2023', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 861.42857143, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056900' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ056900', '53度30复兴2023', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1620.0, 2400.0, NULL, 1722.85714286, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ056900' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057100', '53度青花30复兴生肖兔', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1990.0, NULL, 1787.34352941, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057100' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057100', '53度青花30复兴生肖兔', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3600.0, 3600.0, NULL, 3574.68705882, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057100' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057200', '汾酒（53度1924）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 348.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057200' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057200', '汾酒（53度1924）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2088.0, NULL, NULL, 2088.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057200' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057708', '42度青花30复兴版汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 750.0, NULL, 739.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057708' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057708', '42度青花30复兴版汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4434.0, 4500.0, NULL, 4434.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057708' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057916', '53度青花30复兴版汾酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 690.0, NULL, 838.59248815, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057916' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ057916', '53度青花30复兴版汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5200.0, 4800.0, NULL, 5031.5549289, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ057916' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ058200', '53度青花30复兴生肖龙', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1650.0, 1990.0, NULL, 1181.34333333, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ058200' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ058200', '53度青花30复兴生肖龙', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2160.0, 3600.0, NULL, 2362.68666666, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ058200' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ066200', '青花汾酒（53度26）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 560.0, NULL, 545.25, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ066200' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'FJ066200', '青花汾酒（53度26）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2832.0, 3068.5, NULL, 3271.5, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='FJ066200' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'XHC111', '53度杏花村酒(X18)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 163.3333, NULL, 64.28571429, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='XHC111' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'XHC111', '53度杏花村酒(X18)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 900.0, 2143.0, NULL, 385.71428574, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='XHC111' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0100', '竹叶青酒（38度10版）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 215.0, NULL, -126.03, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0100' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0100', '竹叶青酒（38度10版）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1288.0, NULL, -756.18, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0100' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0101', '45度大玻竹', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 45.5, NULL, 39.14554245, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0101' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0101', '45度大玻竹', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 549.6, 385.0, NULL, 469.7465094, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0101' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0102', '奔富407', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 600.0, 640.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0102' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0102', '奔富407', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0102' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0103', '奔富389', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 450.0, 495.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0103' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0103', '奔富389', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0103' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0104', '竹叶青酒（42度 20版）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 417.0, NULL, 393.8, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0104' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0104', '竹叶青酒（42度 20版）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2362.8, 2500.0, NULL, 2362.8, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0104' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0105', '竹叶青酒（38度 玻瓶）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 17.0, NULL, 11.28163265, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0105' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0105', '竹叶青酒（38度 玻瓶）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 220.0, 288.0, NULL, 270.7591836, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0105' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0106', '53度出口盒瓷', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0106' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0106', '53度出口盒瓷', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 660.0, 835.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0106' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0107', '42度封坛15', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 145.0, 155.0, NULL, 156.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0107' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0107', '42度封坛15', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 900.0, 960.0, NULL, 936.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0107' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0108', '青花汾酒（65度 50 [2024]）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 920.0, NULL, -75.25714286, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0108' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0108', '青花汾酒（65度 50 [2024]）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6321.6, 11000.0, NULL, -903.08571432, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0108' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0109', '53度青花26（品鉴装）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 317.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0109' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0109', '53度青花26（品鉴装）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1902.0, NULL, NULL, 1902.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0109' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0110', '42度侏罗纪汾酒光瓶', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 130.0, NULL, 108.33307692, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0110' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0110', '42度侏罗纪汾酒光瓶', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 650.0, 720.0, NULL, 649.99846152, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0110' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0111', '玫瑰汾酒（28度一带一路）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 185.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0111' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0111', '玫瑰汾酒（28度一带一路）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 828.0, 948.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0111' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0112', '53度出口白瓷', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0112' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0112', '53度出口白瓷', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 660.0, 775.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0112' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0113', '茅台15年', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4250.0, 4550.0, NULL, 4090.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0113' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0113', '茅台15年', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24540.0, 27300.0, NULL, 24540.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0113' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0115', '青花汾酒（53度30复兴生肖马）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2000.0, NULL, 1033.73727273, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0115' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0115', '青花汾酒（53度30复兴生肖马）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2040.0, 4998.0, NULL, 2067.47454546, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0115' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0116', '42度老白汾10', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0116' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0116', '42度老白汾10', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, 780.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0116' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0117', '调酒套装', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 70.0, NULL, NULL, 70.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0117' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0117', '调酒套装', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 70.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0117' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0118', '53度25年君品习酒', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 625.6725, NULL, 590.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0118' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0118', '53度25年君品习酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3540.0, NULL, NULL, 3540.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0118' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0119', '53度习酒1988(新装)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 355.13, NULL, 334.74333333, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0119' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0119', '53度习酒1988(新装)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1998.0, NULL, NULL, 2008.45999998, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0119' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0120', '茅台1935（25年）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 657.95, NULL, 641.7225, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0120' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0120', '茅台1935（25年）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3870.0, 3960.0, NULL, 3850.335, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0120' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0121', '52度五粮液', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 742.0, 779.85, NULL, 737.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0121' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0121', '52度五粮液', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4422.0, NULL, NULL, 4422.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0121' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0122', '52度剑南春', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 389.1, NULL, 390.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0122' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0122', '52度剑南春', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2340.0, NULL, NULL, 2340.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0122' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0123', '五代青花郎', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 631.46, NULL, 638.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0123' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0123', '五代青花郎', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3828.0, NULL, NULL, 3828.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0123' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0124', '52度泸州老窖特曲（十代）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 255.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0124' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0124', '52度泸州老窖特曲（十代）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1530.0, NULL, NULL, 1530.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0124' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0125', '26年茅台原件', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1680.0, 1825.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0125' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0125', '26年茅台原件', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0125' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0126', '53度献礼版', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 112.0, NULL, 75.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0126' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0126', '53度献礼版', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 900.0, NULL, NULL, 900.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0126' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0127', '汾酒（53度礼盒20）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 468.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0127' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0127', '汾酒（53度礼盒20）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 936.0, 1760.0, NULL, 936.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0127' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0128', '53度青花20(660ml)', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 560.0, NULL, 336.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0128' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0128', '53度青花20(660ml)', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2016.0, NULL, NULL, 2016.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0128' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0129', '53度老白汾10礼盒装', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 358.0, NULL, 174.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0129' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0129', '53度老白汾10礼盒装', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 522.0, NULL, NULL, 522.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0129' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0130', '53°茅台王子酒金王子', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 161.11, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0130' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0130', '53°茅台王子酒金王子', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 960.0, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0130' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0131', '80年代贵州大曲', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 145.095, NULL, 140.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0131' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0131', '80年代贵州大曲', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 840.0, NULL, NULL, 840.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0131' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0132', '飞天茅台', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1750.0, 1850.0, NULL, 1866.42521739, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0132' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0132', '飞天茅台', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10080.0, 11300.0, NULL, 11198.55130434, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0132' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0133', '42度杏花村酒（X18）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 141.66666667, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0133' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0133', '42度杏花村酒（X18）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 850.0, NULL, NULL, 850.00000002, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0133' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0134', '丙午马年生肖纪念', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0134' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0134', '丙午马年生肖纪念', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0134' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0135', '赖茅传承蓝500ml', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 266.17, NULL, 267.55, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0135' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0135', '赖茅传承蓝500ml', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1608.0, 1650.0, NULL, 1605.3, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0135' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0136', '53°十年红花郎', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 240.765, NULL, 228.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0136' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0136', '53°十年红花郎', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1368.0, NULL, NULL, 1368.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0136' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0137', '十五年红花郎w', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 353.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0137' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0137', '十五年红花郎w', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2118.0, NULL, NULL, 2118.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0137' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0138', '52°水井坊臻酿八号', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0138' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0138', '52°水井坊臻酿八号', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1680.0, NULL, NULL, 1680.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0138' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0139', '五粮液50毫升', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 90.0, 103.75, NULL, 90.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0139' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0139', '五粮液50毫升', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 540.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0139' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0140', '55度粽壹端午', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 498.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0140' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0140', '55度粽壹端午', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1494.0, NULL, NULL, 1494.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0140' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0141', '45度老白汾10', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0141' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0141', '45度老白汾10', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0141' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0142', '2024年头锅2.5L（龙）', '坛', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0142' AND unit='坛' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0142', '2024年头锅2.5L（龙）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2350.0, 2900.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0142' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0143', '53度20福礼盒装', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 958.0, NULL, 492.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0143' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0143', '53度20福礼盒装', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1476.0, 2460.0, NULL, 1476.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0143' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0144', '青花汾酒（42度26）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0144' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0144', '青花汾酒（42度26）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2832.0, 3158.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0144' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0145', '名士1000ML', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0145' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0145', '名士1000ML', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7380.0, 8304.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0145' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0146', '53度金质20', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0146' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0146', '53度金质20', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2569.04, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0146' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0147', '青花汾酒（42度26）', '盒', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0147' AND unit='盒' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0147', '青花汾酒（42度26）', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2940.0, 2988.0, NULL, NULL, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0147' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0148', '42度冰雪汾酒', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 128.0, NULL, 86.66642857, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0148' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0148', '42度冰雪汾酒', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 520.0, 690.0, NULL, 519.99857142, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0148' AND unit='件' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0149', '25度奶油汾', '瓶', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 240.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0149' AND unit='瓶' AND del_flag=0);
INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)
SELECT 'ZJ0149', '25度奶油汾', '件', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1440.0, NULL, NULL, 1440.0, '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='ZJ0149' AND unit='件' AND del_flag=0);

-- employee
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00001', '会计主管', '', '', '', 'ACTIVE', '2026-06-28', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00001' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00002', '广东汾源酒业', '', '', '', 'ACTIVE', '2024-06-27', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00002' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00003', '张丹枫', '', '', '', 'ACTIVE', '2024-10-08', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00003' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00004', '杜宁宁', '', '', '', 'ACTIVE', '2024-10-11', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00004' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00005', '乔勇军', '', '', '', 'ACTIVE', '2024-11-02', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00005' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00006', '贺腾', '', '', '', 'ACTIVE', '2024-11-11', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00006' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00010', '黄增峰', '', '', '', 'ACTIVE', '2024-11-18', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00010' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00011', '李卓雅', '', '', '', 'ACTIVE', '2025-02-24', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00011' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00015', '杨悦', '', '', '18898459588', 'ACTIVE', '2025-09-16', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00015' AND del_flag=0);
INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)
SELECT '00016', '刘子琴', '', '', '18927528994', 'ACTIVE', '2025-07-03', '[GJP:FYL-OLD]', '广东汾源酒业有限公司', 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='00016' AND del_flag=0);
