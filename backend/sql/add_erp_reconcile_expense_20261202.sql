-- 同步对账菜单 + 费用工作台组件路径修正授权
USE Fenyuan_liquor_industry;

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 145, 140, '同步对账', '/base/reconcile', 'erp/base/reconcile', 'erp:reconcile:list', 1, 'AuditOutlined', 5, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id=145);

UPDATE sys_menu
SET component = 'erp/expense/workbench', permission = 'erp:expense:list', name = '费用工作台'
WHERE id = 171 AND path = '/expense/workbench';

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, 145 FROM DUAL
WHERE EXISTS (SELECT 1 FROM sys_role WHERE id=1)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu WHERE role_id=1 AND menu_id=145);
