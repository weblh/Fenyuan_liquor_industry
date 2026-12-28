-- 库存调拨/报溢/报损菜单
USE Fenyuan_liquor_industry;

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 125, 120, '调拨单', '/stock/transfer', 'erp/bill/index', 'erp:bill:list', 1, 'SwapOutlined', 5, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=125);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 126, 120, '报溢单', '/stock/gain', 'erp/bill/index', 'erp:bill:list', 1, 'PlusSquareOutlined', 6, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=126);
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 127, 120, '报损单', '/stock/loss', 'erp/bill/index', 'erp:bill:list', 1, 'MinusSquareOutlined', 7, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=127);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id IN (125, 126, 127)
  AND EXISTS (SELECT 1 FROM sys_role WHERE id=1)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id=1 AND rm.menu_id=m.id);
