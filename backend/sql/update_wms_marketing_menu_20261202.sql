-- 仓配/营销工作台组件路径
USE Fenyuan_liquor_industry;

UPDATE sys_menu
SET component = 'erp/wms/workbench', permission = 'erp:wms:list', name = '仓配工作台'
WHERE id = 151 AND path = '/wms/workbench';

UPDATE sys_menu
SET component = 'erp/marketing/workbench', permission = 'erp:marketing:list', name = '营销工作台'
WHERE id = 161 AND path = '/marketing/workbench';
