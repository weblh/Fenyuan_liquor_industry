package com.fenyuan.liquor.modules.integration.dingtalk.contact.dto;

import lombok.Data;

@Data
public class DingTalkSyncResultVO {
    private int deptCount;
    private int userCount;
    private int inserted;
    private int updated;
    private int inactivated;
    private int bootstrapAuthorized;
}
