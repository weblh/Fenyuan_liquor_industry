package com.fenyuan.liquor.modules.integration.cmcloud.dto;

import lombok.Builder;
import lombok.Data;

import java.util.LinkedHashMap;
import java.util.Map;

@Data
@Builder
public class CmCloudMasterSyncResult {
    private String type;
    private int count;
    private String message;
    @Builder.Default
    private Map<String, String> warnings = new LinkedHashMap<>();
    @Builder.Default
    private Map<String, Integer> details = new LinkedHashMap<>();
}
