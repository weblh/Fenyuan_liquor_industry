package com.fenyuan.liquor.modules.erp.warehouse;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP仓库")
@RestController
@RequestMapping("/api/erp/warehouses")
@RequiredArgsConstructor
public class ErpWarehouseController {

    private final ErpWarehouseService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:warehouse:list")
    @GetMapping
    public Result<PageResult<ErpWarehouse>> page(@RequestParam(defaultValue = "1") long current,
                                                 @RequestParam(defaultValue = "10") long size,
                                                 @RequestParam(required = false) String warehouseName) {
        return Result.ok(service.page(current, size, warehouseName));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:warehouse:list")
    @GetMapping("/{id}")
    public Result<ErpWarehouse> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:warehouse:add")
    @Log(value = "新增ERP仓库", module = "ERP仓库")
    @PostMapping
    public Result<Void> create(@RequestBody ErpWarehouse entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:warehouse:edit")
    @Log(value = "更新ERP仓库", module = "ERP仓库")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpWarehouse entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:warehouse:delete")
    @Log(value = "删除ERP仓库", module = "ERP仓库")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
