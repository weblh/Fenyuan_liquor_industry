-- 左侧菜单对齐管家婆云财贸+（名称 + 排序）
-- mysql -uroot -p123456 Fenyuan_liquor_industry < backend/sql/fix_erp_menu_gjp_order_20261204.sql

UPDATE sys_menu SET name='采购管理', sort=10 WHERE id=100;
UPDATE sys_menu SET name='销售管理', sort=11 WHERE id=110;
UPDATE sys_menu SET name='库存管理', sort=12 WHERE id=120;
UPDATE sys_menu SET name='仓配管理', sort=13 WHERE id=150;
UPDATE sys_menu SET name='项目管理', sort=14 WHERE id=180;
UPDATE sys_menu SET name='营销管理', sort=15 WHERE id=160;
UPDATE sys_menu SET name='往来管理', sort=16 WHERE id=130;
UPDATE sys_menu SET name='费用管理', sort=17 WHERE id=170;
UPDATE sys_menu SET name='总账管理', sort=18 WHERE id=210;
UPDATE sys_menu SET name='出纳管理', sort=19 WHERE id=220;
UPDATE sys_menu SET name='人事管理', sort=20 WHERE id=190;
UPDATE sys_menu SET name='资产管理', sort=21 WHERE id=200;
UPDATE sys_menu SET name='基础设置', sort=22 WHERE id=140;
UPDATE sys_menu SET sort=30 WHERE id=26;
UPDATE sys_menu SET sort=31 WHERE id=32;
UPDATE sys_menu SET sort=32 WHERE id=68;

-- 补齐角色菜单（含子项 / S7 S8）
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.id FROM sys_menu m
WHERE m.id BETWEEN 100 AND 244
  AND EXISTS (SELECT 1 FROM sys_role WHERE id=1)
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id=1 AND rm.menu_id=m.id);
