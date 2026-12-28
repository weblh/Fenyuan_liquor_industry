-- 钉钉通讯录同步与登录授权
-- mysql ... < backend/sql/add_dingtalk_contact_auth_20261210.sql
-- 注意：勿占用 id=46（已是 business:customerDev:add），改用 81/810/811

USE fenyuan_liquor_industry;

CREATE TABLE IF NOT EXISTS dingtalk_contact (
    id              BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    ding_user_id    VARCHAR(64)  NOT NULL COMMENT '钉钉userid',
    union_id        VARCHAR(64)  DEFAULT NULL COMMENT '钉钉unionId',
    name            VARCHAR(100) DEFAULT NULL COMMENT '姓名',
    mobile          VARCHAR(32)  DEFAULT NULL COMMENT '手机号',
    avatar          VARCHAR(512) DEFAULT NULL COMMENT '头像',
    title           VARCHAR(100) DEFAULT NULL COMMENT '职位',
    dept_id         BIGINT       DEFAULT NULL COMMENT '主部门ID',
    dept_name       VARCHAR(200) DEFAULT NULL COMMENT '主部门名称',
    login_allowed   TINYINT      DEFAULT 0 COMMENT '1允许登录 0禁止',
    is_admin        TINYINT      DEFAULT 0 COMMENT '1超管 0普通',
    active          TINYINT      DEFAULT 1 COMMENT '1在册 0同步后不在通讯录',
    last_sync_time  DATETIME     DEFAULT NULL COMMENT '最近同步时间',
    create_time     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_time     DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    remark          VARCHAR(255) DEFAULT NULL,
    UNIQUE KEY uk_ding_user_id (ding_user_id),
    KEY idx_login_allowed (login_allowed),
    KEY idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='钉钉通讯录缓存与登录授权';

-- 菜单：系统管理 → 钉钉通讯录（按 permission 判重，避免与 id=46 冲突）
INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 81, 1, '钉钉通讯录', '/system/dingtalk', 'system/dingtalk/index', 'system:dingtalk:list', 1, 'CloudSyncOutlined', 6, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:list' OR id = 81);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 810, 81, '同步通讯录', NULL, NULL, 'system:dingtalk:sync', 2, NULL, 1, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:sync' OR id = 810);

INSERT INTO sys_menu (id, parent_id, name, path, component, permission, type, icon, sort, visible, status, del_flag)
SELECT 811, 81, '登录授权', NULL, NULL, 'system:dingtalk:authorize', 2, NULL, 2, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE permission = 'system:dingtalk:authorize' OR id = 811);

-- 纠正旧脚本误挂到 id=46 下的按钮（若曾执行过）
UPDATE sys_menu SET parent_id = 81
WHERE permission IN ('system:dingtalk:sync', 'system:dingtalk:authorize')
  AND parent_id = 46;

-- 授权：超管 + 已有「用户管理」的角色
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
