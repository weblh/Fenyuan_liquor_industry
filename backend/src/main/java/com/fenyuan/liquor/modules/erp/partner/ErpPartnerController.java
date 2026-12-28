package com.fenyuan.liquor.modules.erp.partner;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP客商")
@RestController
@RequestMapping("/api/erp/partners")
@RequiredArgsConstructor
public class ErpPartnerController {

    private final ErpPartnerService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:partner:list")
    @GetMapping
    public Result<PageResult<ErpPartner>> page(@RequestParam(defaultValue = "1") long current,
                                               @RequestParam(defaultValue = "10") long size,
                                               @RequestParam(required = false) String partnerName,
                                               @RequestParam(required = false) String partnerType) {
        return Result.ok(service.page(current, size, partnerName, partnerType));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:partner:list")
    @GetMapping("/{id}")
    public Result<ErpPartner> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:partner:add")
    @Log(value = "新增ERP客商", module = "ERP客商")
    @PostMapping
    public Result<Void> create(@RequestBody ErpPartner entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:partner:edit")
    @Log(value = "更新ERP客商", module = "ERP客商")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpPartner entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:partner:delete")
    @Log(value = "删除ERP客商", module = "ERP客商")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
