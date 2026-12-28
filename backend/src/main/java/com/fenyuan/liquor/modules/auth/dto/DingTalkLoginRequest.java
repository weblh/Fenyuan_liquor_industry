package com.fenyuan.liquor.modules.auth.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;

@Data
public class DingTalkLoginRequest {

    @NotBlank(message = "钉钉授权码不能为空")
    private String authCode;
}
