package com.fenyuan.liquor.modules.erp.context;

import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.config.CmCloudProperties;
import com.fenyuan.liquor.common.result.Result;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.Map;

@Api(tags = "ERP账套上下文")
@RestController
@RequestMapping("/api/erp/account-context")
@RequiredArgsConstructor
public class ErpAccountContextController {

    private final CmCloudProperties cmCloudProperties;

    @ApiOperation("当前逆向账套上下文（不含口令）")
    @RequiresPermission("erp:context:list")
    @GetMapping
    public Result<Map<String, Object>> context() {
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("accountSetName", firstNonBlank(cmCloudProperties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
        data.put("cloudOrgName", firstNonBlank(cmCloudProperties.getCloudOrgName(), ErpAccountDefaults.CLOUD_ORG_NAME));
        data.put("operatorCode", firstNonBlank(cmCloudProperties.getOperatorCode(), ErpAccountDefaults.OPERATOR_CODE));
        data.put("writeBackEnabled", cmCloudProperties.isWriteBackEnabled());
        data.put("syncMode", "api-primary");
        data.put("apiMode", cmCloudProperties.getApiMode());
        data.put("apiBaseUrl", cmCloudProperties.getApiBaseUrl());
        data.put("syncEnabled", cmCloudProperties.isSyncEnabled());
        return Result.ok(data);
    }

    private String firstNonBlank(String value, String fallback) {
        return StringUtils.hasText(value) ? value : fallback;
    }
}
