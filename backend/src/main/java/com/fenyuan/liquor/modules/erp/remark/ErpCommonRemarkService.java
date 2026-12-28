package com.fenyuan.liquor.modules.erp.remark;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ErpCommonRemarkService {

    private final ErpCommonRemarkMapper mapper;

    public PageResult<ErpCommonRemark> page(long current, long size, String content, String category, String excludeCategory) {
        Page<ErpCommonRemark> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpCommonRemark>()
                        .like(StrUtil.isNotBlank(content), ErpCommonRemark::getContent, content)
                        .eq(StrUtil.isNotBlank(category), ErpCommonRemark::getCategory, category)
                        .ne(StrUtil.isNotBlank(excludeCategory), ErpCommonRemark::getCategory, excludeCategory)
                        .orderByAsc(ErpCommonRemark::getSort)
                        .orderByAsc(ErpCommonRemark::getId));
        return PageResult.of(page);
    }

    public List<ErpCommonRemark> listEnabled(String category) {
        return mapper.selectList(new LambdaQueryWrapper<ErpCommonRemark>()
                .eq(ErpCommonRemark::getStatus, 1)
                .eq(StrUtil.isNotBlank(category), ErpCommonRemark::getCategory, category)
                .orderByAsc(ErpCommonRemark::getSort)
                .orderByAsc(ErpCommonRemark::getId));
    }

    public List<String> categories() {
        return mapper.selectList(new LambdaQueryWrapper<ErpCommonRemark>()
                        .select(ErpCommonRemark::getCategory)
                        .isNotNull(ErpCommonRemark::getCategory)
                        .ne(ErpCommonRemark::getCategory, "")
                        .orderByAsc(ErpCommonRemark::getCategory))
                .stream()
                .map(ErpCommonRemark::getCategory)
                .filter(StringUtils::hasText)
                .distinct()
                .collect(Collectors.toList());
    }

    public ErpCommonRemark getById(Long id) {
        ErpCommonRemark entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("常用摘要不存在");
        }
        return entity;
    }

    public void create(ErpCommonRemark entity) {
        if (!StringUtils.hasText(entity.getContent())) {
            throw new BusinessException("摘要内容不能为空");
        }
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (entity.getStatus() == null) {
            entity.setStatus(1);
        }
        if (entity.getSort() == null) {
            entity.setSort(0);
        }
        if (!StringUtils.hasText(entity.getCategory())) {
            entity.setCategory("常用批示语");
        }
        mapper.insert(entity);
    }

    public void update(Long id, ErpCommonRemark entity) {
        getById(id);
        entity.setId(id);
        mapper.updateById(entity);
    }

    public void deleteByIds(String ids) {
        if (!StringUtils.hasText(ids)) {
            return;
        }
        List<Long> idList = Arrays.stream(ids.split(","))
                .filter(StringUtils::hasText)
                .map(Long::valueOf)
                .collect(Collectors.toList());
        if (!idList.isEmpty()) {
            mapper.deleteBatchIds(idList);
        }
    }
}
