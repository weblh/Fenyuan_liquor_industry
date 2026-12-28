package com.fenyuan.liquor.modules.erp.hr;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP人事")
@RestController
@RequestMapping("/api/erp/employees")
@RequiredArgsConstructor
public class ErpEmployeeController {
    private final ErpEmployeeService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:hr:list")
    @GetMapping
    public Result<PageResult<ErpEmployee>> page(@RequestParam(defaultValue = "1") long current,
                                                @RequestParam(defaultValue = "10") long size,
                                                @RequestParam(required = false) String empName,
                                                @RequestParam(required = false) String status) {
        return Result.ok(service.page(current, size, empName, status));
    }

    @RequiresPermission("erp:hr:list")
    @GetMapping("/{id}")
    public Result<ErpEmployee> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @RequiresPermission("erp:hr:add")
    @Log(value = "新增ERP员工", module = "ERP人事")
    @PostMapping
    public Result<Void> create(@RequestBody ErpEmployee entity) {
        service.create(entity);
        return Result.ok();
    }

    @RequiresPermission("erp:hr:edit")
    @Log(value = "更新ERP员工", module = "ERP人事")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpEmployee entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @RequiresPermission("erp:hr:delete")
    @Log(value = "删除ERP员工", module = "ERP人事")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
