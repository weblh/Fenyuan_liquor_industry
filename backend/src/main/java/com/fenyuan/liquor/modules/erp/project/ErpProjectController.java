package com.fenyuan.liquor.modules.erp.project;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Api(tags = "ERP项目")
@RestController
@RequestMapping("/api/erp/projects")
@RequiredArgsConstructor
public class ErpProjectController {
    private final ErpProjectService service;

    @ApiOperation("分页")
    @RequiresPermission("erp:project:list")
    @GetMapping
    public Result<PageResult<ErpProject>> page(@RequestParam(defaultValue = "1") long current,
                                               @RequestParam(defaultValue = "10") long size,
                                               @RequestParam(required = false) String projectName,
                                               @RequestParam(required = false) String status) {
        return Result.ok(service.page(current, size, projectName, status));
    }

    @RequiresPermission("erp:project:list")
    @GetMapping("/{id}")
    public Result<ErpProject> get(@PathVariable Long id) {
        return Result.ok(service.getById(id));
    }

    @RequiresPermission("erp:project:add")
    @Log(value = "新增ERP项目", module = "ERP项目")
    @PostMapping
    public Result<Void> create(@RequestBody ErpProject entity) {
        service.create(entity);
        return Result.ok();
    }

    @RequiresPermission("erp:project:edit")
    @Log(value = "更新ERP项目", module = "ERP项目")
    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody ErpProject entity) {
        service.update(id, entity);
        return Result.ok();
    }

    @RequiresPermission("erp:project:delete")
    @Log(value = "删除ERP项目", module = "ERP项目")
    @DeleteMapping("/{ids}")
    public Result<Void> delete(@PathVariable String ids) {
        service.deleteByIds(ids);
        return Result.ok();
    }
}
