package com.fenyuan.liquor.modules.erp.settle;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP结算方式")
@RestController
@RequestMapping("/api/erp/settle-methods")
@RequiredArgsConstructor
public class ErpSettleMethodController {

    private final ErpSettleMethodService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:settle:list")
    @GetMapping
    public Result<PageResult<ErpSettleMethod>> page(@RequestParam(defaultValue = "1") long current,
                                                    @RequestParam(defaultValue = "10") long size,
                                                    @RequestParam(required = false) String methodName) {
        return Result.ok(service.page(current, size, methodName));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:settle:list")
    @GetMapping("/{id}")
    public Result<ErpSettleMethod> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:settle:add")
    @Log(value = "新增ERP结算方式", module = "ERP结算方式")
    @PostMapping
    public Result<Void> create(@RequestBody ErpSettleMethod entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:settle:edit")
    @Log(value = "更新ERP结算方式", module = "ERP结算方式")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpSettleMethod entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:settle:delete")
    @Log(value = "删除ERP结算方式", module = "ERP结算方式")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
