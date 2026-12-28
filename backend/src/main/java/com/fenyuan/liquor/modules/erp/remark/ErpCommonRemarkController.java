package com.fenyuan.liquor.modules.erp.remark;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Api(tags = "ERP常用摘要")
@RestController
@RequestMapping("/api/erp/common-remarks")
@RequiredArgsConstructor
public class ErpCommonRemarkController {

    private final ErpCommonRemarkService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:remark:list")
    @GetMapping
    public Result<PageResult<ErpCommonRemark>> page(@RequestParam(defaultValue = "1") long current,
                                                    @RequestParam(defaultValue = "10") long size,
                                                    @RequestParam(required = false) String content,
                                                    @RequestParam(required = false) String category,
                                                    @RequestParam(required = false) String excludeCategory) {
        return Result.ok(service.page(current, size, content, category, excludeCategory));
    }

    @ApiOperation("启用列表（单据选用）")
    @GetMapping("/enabled")
    public Result<List<ErpCommonRemark>> listEnabled(@RequestParam(required = false) String category) {
        return Result.ok(service.listEnabled(category));
    }

    @ApiOperation("类别列表")
    @GetMapping("/categories")
    public Result<List<String>> categories() {
        return Result.ok(service.categories());
    }

    @ApiOperation("详情")
    @RequiresPermission("erp:remark:list")
    @GetMapping("/{id}")
    public Result<ErpCommonRemark> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @ApiOperation("新增")
    @RequiresPermission("erp:remark:add")
    @Log(value = "新增常用摘要", module = "常用摘要")
    @PostMapping
    public Result<Void> create(@RequestBody ErpCommonRemark entity) {
        service.create(entity);
        return Result.ok();
    }

    @ApiOperation("更新")
    @RequiresPermission("erp:remark:edit")
    @Log(value = "更新常用摘要", module = "常用摘要")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpCommonRemark entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除")
    @RequiresPermission("erp:remark:delete")
    @Log(value = "删除常用摘要", module = "常用摘要")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
