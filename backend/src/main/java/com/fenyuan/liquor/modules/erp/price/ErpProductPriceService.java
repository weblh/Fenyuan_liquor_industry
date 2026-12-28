package com.fenyuan.liquor.modules.erp.price;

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
public class ErpProductPriceService {

    private final ErpProductPriceMapper mapper;

    public PageResult<ErpProductPrice> page(long current, long size, String productName, String productCode) {
        Page<ErpProductPrice> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpProductPrice>()
                        .like(StrUtil.isNotBlank(productName), ErpProductPrice::getProductName, productName)
                        .like(StrUtil.isNotBlank(productCode), ErpProductPrice::getProductCode, productCode)
                        .orderByAsc(ErpProductPrice::getProductCode)
                        .orderByDesc(ErpProductPrice::getId));
        return PageResult.of(page);
    }

    public ErpProductPrice getById(Long id) {
        ErpProductPrice entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("存货售价不存在");
        }
        return entity;
    }

    public void create(ErpProductPrice entity) {
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        mapper.insert(entity);
    }

    public void update(Long id, ErpProductPrice entity) {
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
