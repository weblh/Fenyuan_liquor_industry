package com.fenyuan.liquor.modules.erp.product;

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
public class ErpProductService {

    private final ErpProductMapper mapper;

    public PageResult<ErpProduct> page(long current, long size, String productName) {
        Page<ErpProduct> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpProduct>()
                        .like(StrUtil.isNotBlank(productName), ErpProduct::getProductName, productName)
                        .orderByAsc(ErpProduct::getProductCode)
                        .orderByAsc(ErpProduct::getId));
        return PageResult.of(page);
    }

    public ErpProduct getById(Long id) {
        ErpProduct entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("存货不存在");
        }
        return entity;
    }

    public void create(ErpProduct entity) {
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (!StringUtils.hasText(entity.getUnit())) {
            entity.setUnit("件");
        }
        mapper.insert(entity);
    }

    public void update(Long id, ErpProduct entity) {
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
