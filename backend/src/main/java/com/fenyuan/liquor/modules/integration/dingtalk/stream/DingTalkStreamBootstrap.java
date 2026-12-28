package com.fenyuan.liquor.modules.integration.dingtalk.stream;

import com.dingtalk.open.app.api.OpenDingTalkClient;
import com.dingtalk.open.app.api.OpenDingTalkStreamClientBuilder;
import com.dingtalk.open.app.api.security.AuthClientCredential;
import com.fenyuan.liquor.modules.integration.dingtalk.config.DingTalkProperties;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;

/**
 * 启动钉钉 Stream 长连接，供开发者后台「已完成接入，验证连接通道」探测。
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(prefix = "dingtalk.stream", name = "enabled", havingValue = "true")
public class DingTalkStreamBootstrap {

    private final DingTalkProperties properties;
    private final DingTalkEventConsumer eventConsumer;

    private OpenDingTalkClient client;

    @PostConstruct
    public void start() throws Exception {
        String clientId = properties.getClientId();
        String clientSecret = properties.getClientSecret();
        if (!StringUtils.hasText(clientId) || !StringUtils.hasText(clientSecret)) {
            log.warn("[DingTalk] stream enabled but client-id/secret empty, skip connect");
            return;
        }
        client = OpenDingTalkStreamClientBuilder.custom()
                .credential(new AuthClientCredential(clientId, clientSecret))
                .registerAllEventListener(eventConsumer)
                .build();
        client.start();
        log.info("[DingTalk] Stream client started, clientId={}", clientId);
    }

    @PreDestroy
    public void stop() {
        if (client == null) {
            return;
        }
        try {
            client.stop();
            log.info("[DingTalk] Stream client stopped");
        } catch (Exception e) {
            log.warn("[DingTalk] Stream client stop failed: {}", e.getMessage());
        }
    }
}
