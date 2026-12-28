package com.fenyuan.liquor.modules.erp.price;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP存货售价")
@RestController
@RequestMapping("/api/erp/product-prices")
@RequiredArgsConstructor
public class ErpProductPriceController {

    private final ErpProductPriceService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:price:list")
    @GetMapping
    public Result<PageResult<ErpProductPrice>> page(@RequestParam(defaultValue = "1") long current,
                                                    @RequestParam(defaultValue = "10") long size,
                                                    @RequestParam(required = false) String productName,
                                                    @RequestParam(required = false) String productCode) {
        return Result.ok(service.page(current, size, productName, productCode));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:price:list")
    @GetMapping("/{id}")
    public Result<ErpProductPrice> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:price:add")
    @Log(value = "新增ERP存货售价", module = "ERP存货售价")
    @PostMapping
    public Result<Void> create(@RequestBody ErpProductPrice entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:price:edit")
    @Log(value = "更新ERP存货售价", module = "ERP存货售价")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpProductPrice entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:price:delete")
    @Log(value = "删除ERP存货售价", module = "ERP存货售价")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
