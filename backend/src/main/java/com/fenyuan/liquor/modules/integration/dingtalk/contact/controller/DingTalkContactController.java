package com.fenyuan.liquor.modules.integration.dingtalk.contact.controller;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.dto.DingTalkAuthorizeRequest;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.dto.DingTalkSyncResultVO;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.entity.DingTalkContact;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.service.DingTalkContactService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "钉钉通讯录授权")
@RestController
@RequestMapping("/api/dingtalk/contacts")
@RequiredArgsConstructor
public class DingTalkContactController {

    private final DingTalkContactService contactService;

    @ApiOperation("分页查询已同步通讯录")
    @RequiresPermission("system:dingtalk:list")
    @GetMapping
    public Result<PageResult<DingTalkContact>> page(@RequestParam(defaultValue = "1") long current,
                                                    @RequestParam(defaultValue = "10") long size,
                                                    @RequestParam(required = false) String name,
                                                    @RequestParam(required = false) Integer loginAllowed,
                                                    @RequestParam(required = false) Integer active) {
        return Result.ok(contactService.page(current, size, name, loginAllowed, active));
    }

    @ApiOperation("从钉钉同步通讯录")
    @RequiresPermission("system:dingtalk:sync")
    @Log(value = "同步钉钉通讯录", module = "钉钉通讯录")
    @PostMapping("/sync")
    public Result<DingTalkSyncResultVO> sync() {
        return Result.ok(contactService.syncFromDingTalk());
    }

    @ApiOperation("授权/取消登录（单条）")
    @RequiresPermission("system:dingtalk:authorize")
    @Log(value = "钉钉登录授权", module = "钉钉通讯录")
    @PutMapping("/{id}/authorize")
    public Result<Void> authorize(@PathVariable Long id, @RequestBody DingTalkAuthorizeRequest request) {
        contactService.authorize(id, request);
        return Result.ok();
    }

    @ApiOperation("批量授权/取消登录")
    @RequiresPermission("system:dingtalk:authorize")
    @Log(value = "钉钉批量登录授权", module = "钉钉通讯录")
    @PutMapping("/batch-authorize")
    public Result<Void> batchAuthorize(@RequestBody DingTalkAuthorizeRequest request) {
        contactService.batchAuthorize(request);
        return Result.ok();
    }
}
