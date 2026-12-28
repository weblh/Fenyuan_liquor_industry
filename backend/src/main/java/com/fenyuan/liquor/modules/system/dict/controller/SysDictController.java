package com.fenyuan.liquor.modules.system.dict.controller;

import com.fenyuan.liquor.common.annotation.Log;
import com.fenyuan.liquor.common.annotation.RequiresPermission;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.common.result.Result;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictData;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictType;
import com.fenyuan.liquor.modules.system.dict.service.SysDictService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Api(tags = "字典管理")
@RestController
@RequestMapping("/api/dicts")
@RequiredArgsConstructor
public class SysDictController {

    private final SysDictService service;

    @ApiOperation("字典类型分页")
    @RequiresPermission("system:dict:list")
    @GetMapping("/types")
    public Result<PageResult<SysDictType>> pageTypes(@RequestParam(defaultValue = "1") long current,
                                                     @RequestParam(defaultValue = "20") long size,
                                                     @RequestParam(required = false) String name,
                                                     @RequestParam(required = false) String code) {
        return Result.ok(service.pageTypes(current, size, name, code));
    }

    @ApiOperation("启用的字典类型列表")
    @RequiresPermission("system:dict:list")
    @GetMapping("/types/all")
    public Result<List<SysDictType>> listTypes() {
        return Result.ok(service.listTypes());
    }

    @ApiOperation("新增字典类型")
    @RequiresPermission("system:dict:add")
    @Log(value = "新增字典类型", module = "字典管理")
    @PostMapping("/types")
    public Result<Void> createType(@RequestBody SysDictType entity) {
        service.createType(entity);
        return Result.ok();
    }

    @ApiOperation("更新字典类型")
    @RequiresPermission("system:dict:edit")
    @Log(value = "更新字典类型", module = "字典管理")
    @PutMapping("/types/{id}")
    public Result<Void> updateType(@PathVariable Long id, @RequestBody SysDictType entity) {
        service.updateType(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除字典类型")
    @RequiresPermission("system:dict:delete")
    @Log(value = "删除字典类型", module = "字典管理")
    @DeleteMapping("/types/{ids}")
    public Result<Void> deleteTypes(@PathVariable String ids) {
        service.deleteTypes(ids);
        return Result.ok();
    }

    @ApiOperation("字典数据分页")
    @RequiresPermission("system:dict:list")
    @GetMapping("/data")
    public Result<PageResult<SysDictData>> pageData(@RequestParam(defaultValue = "1") long current,
                                                    @RequestParam(defaultValue = "20") long size,
                                                    @RequestParam(required = false) Long dictTypeId,
                                                    @RequestParam(required = false) String label) {
        return Result.ok(service.pageData(current, size, dictTypeId, label));
    }

    @ApiOperation("按编码取启用字典项（单据下拉）")
    @GetMapping("/data/by-code/{code}")
    public Result<List<SysDictData>> listByCode(@PathVariable String code) {
        return Result.ok(service.listByCode(code));
    }

    @ApiOperation("新增字典数据")
    @RequiresPermission("system:dict:add")
    @Log(value = "新增字典数据", module = "字典管理")
    @PostMapping("/data")
    public Result<Void> createData(@RequestBody SysDictData entity) {
        service.createData(entity);
        return Result.ok();
    }

    @ApiOperation("更新字典数据")
    @RequiresPermission("system:dict:edit")
    @Log(value = "更新字典数据", module = "字典管理")
    @PutMapping("/data/{id}")
    public Result<Void> updateData(@PathVariable Long id, @RequestBody SysDictData entity) {
        service.updateData(id, entity);
        return Result.ok();
    }

    @ApiOperation("删除字典数据")
    @RequiresPermission("system:dict:delete")
    @Log(value = "删除字典数据", module = "字典管理")
    @DeleteMapping("/data/{ids}")
    public Result<Void> deleteData(@PathVariable String ids) {
        service.deleteData(ids);
        return Result.ok();
    }
}
