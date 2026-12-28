package com.fenyuan.liquor.modules.erp.reconcile;

import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

@Api(tags = "ERP同步对账")
@RestController
@RequestMapping("/api/erp/reconcile")
@RequiredArgsConstructor
public class ErpReconcileController {

    private final ErpReconcileService service;

    @ApiOperation("同步对账总览")
    @RequiresPermission("erp:reconcile:list")
    @GetMapping
    public Result<ErpReconcileVO> overview() {
        return Result.ok(service.overview());
    }

    @ApiOperation("单据明细对账列表")
    @RequiresPermission("erp:reconcile:list")
    @GetMapping("/bills")
    public Result<List<Map<String, Object>>> bills(
            @RequestParam(required = false) String billType,
            @RequestParam(required = false) Boolean syncedOnly,
            @RequestParam(required = false) Boolean localOnly,
            @RequestParam(required = false, defaultValue = "500") Integer limit) {
        return Result.ok(service.billDetails(billType, syncedOnly, localOnly, limit));
    }

    @ApiOperation("导出单据明细对账 CSV")
    @RequiresPermission("erp:reconcile:list")
    @GetMapping("/bills/export")
    public ResponseEntity<byte[]> exportBills(
            @RequestParam(required = false) String billType,
            @RequestParam(required = false) Boolean syncedOnly,
            @RequestParam(required = false) Boolean localOnly) {
        String csv = service.billDetailsCsv(billType, syncedOnly, localOnly);
        byte[] body = csv.getBytes(StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=erp-reconcile-bills.csv")
                .contentType(new MediaType("text", "csv", StandardCharsets.UTF_8))
                .body(body);
    }
}
