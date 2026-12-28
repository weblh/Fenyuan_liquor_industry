-- 基础资料：表关联流程页菜单
USE Fenyuan_liquor_industry;

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 146, 140, '表关联流程', '/base/relations', 'erp/base/relationsFlow', 'erp:bill:list', 1, 'ApartmentOutlined', 6, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE id = 146);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, 146 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_role_menu WHERE role_id = 1 AND menu_id = 146);
