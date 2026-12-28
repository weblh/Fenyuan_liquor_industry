-- FYL 字典修复（只读源口径，禁止反写管家婆）
-- 1) 先软删名称含 ? 的脏仓库行（避免 uk_wh_name 冲突）
-- 2) 仓库名按编码回写
-- 3) 同编码重复行只留一条
-- 4) 计量单位补「坛」
-- 5) 空客户编码补号
-- 6) 售价按 (product_code, unit) 补缺：再执行 seed_erp_fyl_dict_20261215.sql

-- Soft-delete garbled names first
UPDATE erp_warehouse SET del_flag=1, update_time=CURRENT_TIMESTAMP
WHERE del_flag=0 AND warehouse_name LIKE '%?%';

-- warehouse names (from docs/guanjiapo/fyl-old-export/仓库-*.csv)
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

-- Keep one active row per warehouse_code
UPDATE erp_warehouse w
JOIN (
  SELECT warehouse_code, MIN(id) AS keep_id
  FROM erp_warehouse
  WHERE del_flag=0 AND warehouse_code IS NOT NULL AND warehouse_code <> ''
  GROUP BY warehouse_code
  HAVING COUNT(*) > 1
) d ON w.warehouse_code = d.warehouse_code AND w.id <> d.keep_id AND w.del_flag=0
SET w.del_flag=1, w.update_time=CURRENT_TIMESTAMP;

-- unit: 坛
INSERT INTO sys_dict_data (dict_type_id, label, value, sort, is_default, status)
SELECT t.id, '坛', '坛', 5, 0, 1 FROM sys_dict_type t
WHERE t.code = 'erp_unit' AND t.del_flag = 0
  AND NOT EXISTS (SELECT 1 FROM sys_dict_data d WHERE d.dict_type_id = t.id AND d.value = '坛' AND d.del_flag = 0);

-- empty customer code
UPDATE erp_partner SET partner_code='C_NOCODE_01', update_time=CURRENT_TIMESTAMP
WHERE partner_name='佛山市林庭建筑装饰有限公司' AND partner_type='CUSTOMER' AND del_flag=0
  AND (partner_code IS NULL OR partner_code='');
