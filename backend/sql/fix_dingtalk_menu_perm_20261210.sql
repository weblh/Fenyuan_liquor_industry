-- 修复：钉钉通讯录菜单 id=46 与 business:customerDev:add 冲突，导致 system:dingtalk:list 未写入
-- mysql ... < backend/sql/fix_dingtalk_menu_perm_20261210.sql
-- 执行后请重新登录，权限才会刷新到会话

USE fenyuan_liquor_industry;

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 81, 1, '钉钉通讯录', '/system/dingtalk', 'system/dingtalk/index', 'system:dingtalk:list', 1, 'CloudSyncOutlined', 6, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:list' OR id = 81);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 810, 81, '同步通讯录', NULL, NULL, 'system:dingtalk:sync', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:sync' OR id = 810);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 811, 81, '登录授权', NULL, NULL, 'system:dingtalk:authorize', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:authorize' OR id = 811);

UPDATE sys_menu SET parent_id = 81
WHERE permission IN ('system:dingtalk:sync', 'system:dingtalk:authorize')
  AND parent_id = 46;

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.permission IN ('system:dingtalk:list', 'system:dingtalk:sync', 'system:dingtalk:authorize')
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id = 1 AND rm.menu_id = m.id);

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT DISTINCT rm.role_id, m.id
FROM sys_role_menu rm
INNER JOIN sys_menu m ON m.permission IN ('system:dingtalk:list', 'system:dingtalk:sync', 'system:dingtalk:authorize')
WHERE rm.menu_id = 2
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu x WHERE x.role_id = rm.role_id AND x.menu_id = m.id
  );
