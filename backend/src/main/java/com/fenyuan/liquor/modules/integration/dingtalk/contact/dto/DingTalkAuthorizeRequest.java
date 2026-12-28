package com.fenyuan.liquor.modules.integration.dingtalk.contact.dto;

import lombok.Data;

import java.util.List;

@Data
public class DingTalkAuthorizeRequest {
    /** 单条授权时用路径 id；批量时用 ids */
    private List<Long> ids;
    /** 1 允许登录 / 0 取消 */
    private Integer loginAllowed;
    /** 1 超管 / 0 普通；null 表示不改 */
    private Integer isAdmin;
}
