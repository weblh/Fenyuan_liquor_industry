package com.fenyuan.liquor.modules.erp.bill;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP统一单据")
@RestController
@RequestMapping("/api/erp/bills")
@RequiredArgsConstructor
public class ErpBillController {

    private final ErpBillService service;
    private final ErpBillRelationService relationService;

    @ApiOperation("分页")
    @RequiresPermission("erp:bill:list")
    @GetMapping
    public Result<PageResult<ErpBill>> page(@RequestParam(defaultValue = "1") long current,
                                            @RequestParam(defaultValue = "10") long size,
                                            @RequestParam(required = false) String billType,
                                            @RequestParam(required = false) String billNo,
                                            @RequestParam(required = false) String partnerName,
                                            @RequestParam(required = false) String status,
                                            @RequestParam(required = false) String dateFrom,
                                            @RequestParam(required = false) String dateTo) {
        return Result.ok(service.page(current, size, billType, billNo, partnerName, status, dateFrom, dateTo));
    }

    @ApiOperation("详情含行")
    @RequiresPermission("erp:bill:list")
    @GetMapping("/{id}")
    public Result<ErpBillVO> get(@PathVariable Long id) {
        return Result.ok(service.getDetail(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:bill:add")
    @Log(value = "新增ERP单据", module = "ERP单据")
    @PostMapping
    public Result<ErpBillVO> create(@RequestBody ErpBillVO vo) {
        service.create(vo);
        return Result.ok(service.getDetail(vo.getId()));
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:bill:edit")
    @Log(value = "更新ERP单据", module = "ERP单据")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpBillVO vo) {
        service.update(id, vo);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:bill:delete")
    @Log(value = "删除ERP单据", module = "ERP单据")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }

    @ApiOperation("变更状态")
    @RequiresPermission("erp:bill:edit")
    @Log(value = "变更ERP单据状态", module = "ERP单据")
    @PutMapping("/{id}/status")
    public Result<Void> changeStatus(@PathVariable Long id, @RequestParam String status) {
        service.changeStatus(id, status);
        return Result.ok();
    }

    @ApiOperation("批量变更状态")
    @RequiresPermission("erp:bill:edit")
    @Log(value = "批量变更ERP单据状态", module = "ERP单据")
    @PutMapping("/batch-status")
    public Result<Integer> batchStatus(@RequestParam String ids, @RequestParam String status) {
        return Result.ok(service.batchChangeStatus(ids, status));
    }

    @ApiOperation("单据下推（生成本地草稿，不反写管家婆）")
    @RequiresPermission("erp:bill:add")
    @Log(value = "ERP单据下推", module = "ERP单据")
    @PostMapping("/{id}/push-down")
    public Result<ErpBillVO> pushDown(@PathVariable Long id,
                                      @RequestParam(required = false) String targetBillType) {
        return Result.ok(service.pushDown(id, targetBillType));
    }

    @ApiOperation("单据关联图（主档/上下游/往来/库存台账）")
    @RequiresPermission("erp:bill:list")
    @GetMapping("/{id}/relations")
    public Result<ErpBillRelationVO> relations(@PathVariable Long id) {
        return Result.ok(relationService.load(id));
    }
}
