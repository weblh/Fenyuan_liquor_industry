package com.fenyuan.liquor.modules.erp.arap;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP往来")
@RestController
@RequestMapping("/api/erp/arap-bills")
@RequiredArgsConstructor
public class ErpArapBillController {

    private final ErpArapBillService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:arap:list")
    @GetMapping
    public Result<PageResult<ErpArapBill>> page(@RequestParam(defaultValue = "1") long current,
                                                @RequestParam(defaultValue = "10") long size,
                                                @RequestParam(required = false) String arapType,
                                                @RequestParam(required = false) String billNo,
                                                @RequestParam(required = false) String partnerName,
                                                @RequestParam(required = false) String status) {
        return Result.ok(service.page(current, size, arapType, billNo, partnerName, status));
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:arap:list")
    @GetMapping("/{id}")
    public Result<ErpArapBill> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:arap:add")
    @Log(value = "新增ERP往来", module = "ERP往来")
    @PostMapping
    public Result<Void> create(@RequestBody ErpArapBill entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:arap:edit")
    @Log(value = "更新ERP往来", module = "ERP往来")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpArapBill entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:arap:delete")
    @Log(value = "删除ERP往来", module = "ERP往来")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
