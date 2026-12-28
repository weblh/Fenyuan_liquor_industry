package com.fenyuan.liquor.modules.integration.dingtalk.stream;

import com.dingtalk.open.app.api.GenericEventListener;
import com.dingtalk.open.app.api.message.GenericOpenDingTalkEvent;
import com.dingtalk.open.app.stream.protocol.event.EventAckStatus;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * 接收钉钉事件订阅推送；当前仅落日志，后续按事件类型扩展业务。
 */
@Slf4j
@Component
public class DingTalkEventConsumer implements GenericEventListener {

    @Override
    public EventAckStatus onEvent(GenericOpenDingTalkEvent event) {
        Long born = event.getEventBornTime();
        long delayMs = born == null ? -1L : System.currentTimeMillis() - born;
        log.info(
                "[DingTalk] event received delay={}ms type={} id={} corpId={} unifiedAppId={} data={}",
                delayMs,
                event.getEventType(),
                event.getEventId(),
                event.getEventCorpId(),
                event.getEventUnifiedAppId(),
                event.getData());
        return EventAckStatus.SUCCESS;
    }
}
