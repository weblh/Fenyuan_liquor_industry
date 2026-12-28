package com.fenyuan.liquor.modules.erp.stock;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Api(tags = "ERP库存关联")
@RestController
@RequestMapping("/api/erp/stock")
@RequiredArgsConstructor
public class ErpStockController {

    private final ErpStockBalanceMapper balanceMapper;
    private final ErpStockLedgerMapper ledgerMapper;
    private final ErpStockRebuildService rebuildService;

    @ApiOperation("库存余额")
    @RequiresPermission("erp:bill:list")
    @GetMapping("/balances")
    public Result<PageResult<ErpStockBalance>> balances(@RequestParam(defaultValue = "1") long current,
                                                        @RequestParam(defaultValue = "20") long size,
                                                        @RequestParam(required = false) String productName,
                                                        @RequestParam(required = false) String warehouseName) {
        Page<ErpStockBalance> page = balanceMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpStockBalance>()
                        .like(StrUtil.isNotBlank(productName), ErpStockBalance::getProductName, productName)
                        .like(StrUtil.isNotBlank(warehouseName), ErpStockBalance::getWarehouseName, warehouseName)
                        .orderByDesc(ErpStockBalance::getUpdateTime));
        return Result.ok(PageResult.of(page));
    }

    @ApiOperation("库存台账")
    @RequiresPermission("erp:bill:list")
    @GetMapping("/ledgers")
    public Result<PageResult<ErpStockLedger>> ledgers(@RequestParam(defaultValue = "1") long current,
                                                      @RequestParam(defaultValue = "20") long size,
                                                      @RequestParam(required = false) Long billId,
                                                      @RequestParam(required = false) String productName,
                                                      @RequestParam(required = false) String status) {
        Page<ErpStockLedger> page = ledgerMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpStockLedger>()
                        .eq(billId != null, ErpStockLedger::getBillId, billId)
                        .like(StrUtil.isNotBlank(productName), ErpStockLedger::getProductName, productName)
                        .eq(StrUtil.isNotBlank(status), ErpStockLedger::getStatus, status)
                        .orderByDesc(ErpStockLedger::getId));
        return Result.ok(PageResult.of(page));
    }

    @ApiOperation("按已过账进销存单据重算库存台账/余额")
    @RequiresPermission("erp:bill:edit")
    @Log(value = "重算ERP库存", module = "ERP库存")
    @PostMapping("/rebuild")
    public Result<Integer> rebuild() {
        return Result.ok(rebuildService.rebuildPostedStock());
    }
}
