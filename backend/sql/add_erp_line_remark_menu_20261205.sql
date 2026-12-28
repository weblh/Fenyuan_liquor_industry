-- 行摘要菜单与种子（若已执行过 add_erp_dict_remark_20261205.sql 全量脚本可跳过重复项）
USE Fenyuan_liquor_industry;

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H01', '采购入库', 'CGRK', '行摘要', 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '采购入库' AND category = '行摘要' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H02', '补货', 'BH', '行摘要', 2, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '补货' AND category = '行摘要' AND del_flag = 0);

INSERT INTO erp_common_remark (remark_code, content, query_code, category, sort, status)
SELECT 'H03', '赠品', 'ZP', '行摘要', 3, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM erp_common_remark WHERE content = '赠品' AND category = '行摘要' AND del_flag = 0);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 148, 140, '行摘要', '/base/line-remark', 'erp/base/lineRemark', 'erp:remark:list', 1, 'FormOutlined', 4, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 148);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, 148 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_role_menu WHERE role_id = 1 AND menu_id = 148);
