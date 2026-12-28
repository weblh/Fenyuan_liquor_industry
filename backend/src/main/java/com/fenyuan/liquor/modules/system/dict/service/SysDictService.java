package com.fenyuan.liquor.modules.system.dict.service;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictData;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictType;
import com.fenyuan.liquor.modules.system.dict.mapper.SysDictDataMapper;
import com.fenyuan.liquor.modules.system.dict.mapper.SysDictTypeMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class SysDictService {

    private final SysDictTypeMapper typeMapper;
    private final SysDictDataMapper dataMapper;

    public PageResult<SysDictType> pageTypes(long current, long size, String name, String code) {
        Page<SysDictType> page = typeMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<SysDictType>()
                        .like(StrUtil.isNotBlank(name), SysDictType::getName, name)
                        .like(StrUtil.isNotBlank(code), SysDictType::getCode, code)
                        .orderByAsc(SysDictType::getId));
        return PageResult.of(page);
    }

    public List<SysDictType> listTypes() {
        return typeMapper.selectList(new LambdaQueryWrapper<SysDictType>()
                .eq(SysDictType::getStatus, 1)
                .orderByAsc(SysDictType::getId));
    }

    public SysDictType getType(Long id) {
        SysDictType entity = typeMapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("字典类型不存在");
        }
        return entity;
    }

    public void createType(SysDictType entity) {
        if (!StringUtils.hasText(entity.getName()) || !StringUtils.hasText(entity.getCode())) {
            throw new BusinessException("字典名称和编码不能为空");
        }
        Long cnt = typeMapper.selectCount(new LambdaQueryWrapper<SysDictType>()
                .eq(SysDictType::getCode, entity.getCode()));
        if (cnt != null && cnt > 0) {
            throw new BusinessException("字典编码已存在");
        }
        if (entity.getStatus() == null) {
            entity.setStatus(1);
        }
        typeMapper.insert(entity);
    }

    public void updateType(Long id, SysDictType entity) {
        getType(id);
        Long cnt = typeMapper.selectCount(new LambdaQueryWrapper<SysDictType>()
                .eq(SysDictType::getCode, entity.getCode())
                .ne(SysDictType::getId, id));
        if (cnt != null && cnt > 0) {
            throw new BusinessException("字典编码已存在");
        }
        entity.setId(id);
        typeMapper.updateById(entity);
    }

    @Transactional(rollbackFor = Exception.class)
    public void deleteTypes(String ids) {
        List<Long> idList = parseIds(ids);
        if (idList.isEmpty()) {
            return;
        }
        typeMapper.deleteBatchIds(idList);
        dataMapper.delete(new LambdaQueryWrapper<SysDictData>().in(SysDictData::getDictTypeId, idList));
    }

    public PageResult<SysDictData> pageData(long current, long size, Long dictTypeId, String label) {
        if (dictTypeId == null) {
            return PageResult.of(new Page<>(current, size));
        }
        Page<SysDictData> page = dataMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<SysDictData>()
                        .eq(SysDictData::getDictTypeId, dictTypeId)
                        .like(StrUtil.isNotBlank(label), SysDictData::getLabel, label)
                        .orderByAsc(SysDictData::getSort)
                        .orderByAsc(SysDictData::getId));
        return PageResult.of(page);
    }

    public List<SysDictData> listByCode(String code) {
        if (!StringUtils.hasText(code)) {
            return Collections.emptyList();
        }
        SysDictType type = typeMapper.selectOne(new LambdaQueryWrapper<SysDictType>()
                .eq(SysDictType::getCode, code)
                .eq(SysDictType::getStatus, 1)
                .last("LIMIT 1"));
        if (type == null) {
            return Collections.emptyList();
        }
        return dataMapper.selectList(new LambdaQueryWrapper<SysDictData>()
                .eq(SysDictData::getDictTypeId, type.getId())
                .eq(SysDictData::getStatus, 1)
                .orderByAsc(SysDictData::getSort)
                .orderByAsc(SysDictData::getId));
    }

    public SysDictData getData(Long id) {
        SysDictData entity = dataMapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("字典数据不存在");
        }
        return entity;
    }

    public void createData(SysDictData entity) {
        if (entity.getDictTypeId() == null || !StringUtils.hasText(entity.getLabel()) || !StringUtils.hasText(entity.getValue())) {
            throw new BusinessException("字典类型、标签、值不能为空");
        }
        getType(entity.getDictTypeId());
        if (entity.getSort() == null) {
            entity.setSort(0);
        }
        if (entity.getStatus() == null) {
            entity.setStatus(1);
        }
        if (entity.getIsDefault() == null) {
            entity.setIsDefault(0);
        }
        dataMapper.insert(entity);
    }

    public void updateData(Long id, SysDictData entity) {
        getData(id);
        entity.setId(id);
        dataMapper.updateById(entity);
    }

    public void deleteData(String ids) {
        List<Long> idList = parseIds(ids);
        if (!idList.isEmpty()) {
            dataMapper.deleteBatchIds(idList);
        }
    }

    private List<Long> parseIds(String ids) {
        if (!StringUtils.hasText(ids)) {
            return Collections.emptyList();
        }
        return Arrays.stream(ids.split(","))
                .filter(StringUtils::hasText)
                .map(Long::valueOf)
                .collect(Collectors.toList());
    }
}
