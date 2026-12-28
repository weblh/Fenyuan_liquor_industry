package com.fenyuan.liquor.modules.integration.dingtalk.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

/**
 * 钉钉企业内部应用凭证、Stream 与免登白名单。
 * Client ID / Secret 见开发者后台「凭证与基础信息」。
 */
@Data
@Component
@ConfigurationProperties(prefix = "dingtalk")
public class DingTalkProperties {

    /** 企业 CorpId（免登 requestAuthCode 必填） */
    private String corpId = "";

    /** Client ID（原 AppKey） */
    private String clientId = "";

    /** Client Secret（原 AppSecret） */
    private String clientSecret = "";

    private Stream stream = new Stream();

    private Login login = new Login();

    @Data
    public static class Stream {
        /** 是否启动 Stream 长连接（验证连接通道前需为 true） */
        private boolean enabled = false;
    }

    @Data
    public static class Login {
        /** 是否启用钉钉免登 */
        private boolean enabled = true;

        /**
         * 允许登录的钉钉姓名（通讯录展示名），精确匹配（忽略首尾空格）。
         * 未命中且未命中 allowed-user-ids 时拒绝并提示「无权限」。
         */
        private List<String> allowedNames = new ArrayList<>();

        /**
         * 允许登录的钉钉 userid（可选，优先于姓名）。
         */
        private List<String> allowedUserIds = new ArrayList<>();

        /**
         * 超管姓名列表（命中后本地账号 is_admin=1 + ROLE_ADMIN）。
         */
        private List<String> adminNames = new ArrayList<>();
    }
}
