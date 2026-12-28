package com.fenyuan.liquor.modules.integration.dingtalk.auth;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DingTalkUserProfile {
    private String userId;
    private String unionId;
    private String name;
    private String avatar;
    private String mobile;
}
