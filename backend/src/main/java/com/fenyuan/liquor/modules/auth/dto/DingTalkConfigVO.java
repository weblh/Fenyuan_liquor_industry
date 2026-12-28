package com.fenyuan.liquor.modules.auth.dto;

import lombok.Data;

@Data
public class DingTalkConfigVO {
    private boolean enabled;
    private String corpId;
    private String clientId;
}
