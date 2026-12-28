package com.fenyuan.liquor.modules.erp.product;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP存货")
@RestController
@RequestMapping("/api/erp/products")
@RequiredArgsConstructor
public class ErpProductController {

    private final ErpProductService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:product:list")
    @GetMapping
    public Result<PageResult<ErpProduct>> page(@RequestParam(defaultValue = "1") long current,
                                               @RequestParam(defaultValue = "10") long size,
                                               @RequestParam(required = false) String productName) {
        return Result.ok(service.page(current, size, productName));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:product:list")
    @GetMapping("/{id}")
    public Result<ErpProduct> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:product:add")
    @Log(value = "新增ERP存货", module = "ERP存货")
    @PostMapping
    public Result<Void> create(@RequestBody ErpProduct entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:product:edit")
    @Log(value = "更新ERP存货", module = "ERP存货")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpProduct entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:product:delete")
    @Log(value = "删除ERP存货", module = "ERP存货")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
