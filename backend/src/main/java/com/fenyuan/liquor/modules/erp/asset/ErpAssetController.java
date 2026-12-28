package com.fenyuan.liquor.modules.erp.asset;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP资产")
@RestController
@RequestMapping("/api/erp/assets")
@RequiredArgsConstructor
public class ErpAssetController {
    private final ErpAssetService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:asset:list")
    @GetMapping
    public Result<PageResult<ErpAsset>> page(@RequestParam(defaultValue = "1") long current,
                                             @RequestParam(defaultValue = "10") long size,
                                             @RequestParam(required = false) String assetName,
                                             @RequestParam(required = false) String status) {
        return Result.ok(service.page(current, size, assetName, status));
    }

    @RequiresPermission("erp:asset:list")
    @GetMapping("/{id}")
    public Result<ErpAsset> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @RequiresPermission("erp:asset:add")
    @Log(value = "新增ERP资产", module = "ERP资产")
    @PostMapping
    public Result<Void> create(@RequestBody ErpAsset entity) {
        service.create(entity);
        return Result.ok();
    }

    @RequiresPermission("erp:asset:edit")
    @Log(value = "更新ERP资产", module = "ERP资产")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpAsset entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @RequiresPermission("erp:asset:delete")
    @Log(value = "删除ERP资产", module = "ERP资产")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
