package com.fenyuan.liquor.modules.erp.partner;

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
public class ErpPartnerService {

    private final ErpPartnerMapper mapper;

    public PageResult<ErpPartner> page(long current, long size, String partnerName, String partnerType) {
        Page<ErpPartner> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpPartner>()
                        .like(StrUtil.isNotBlank(partnerName), ErpPartner::getPartnerName, partnerName)
                        .eq(StrUtil.isNotBlank(partnerType), ErpPartner::getPartnerType, partnerType)
                        .orderByDesc(ErpPartner::getId));
        return PageResult.of(page);
    }

    public ErpPartner getById(Long id) {
        ErpPartner entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("客商不存在");
        }
        return entity;
    }

    public void create(ErpPartner entity) {
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (!StringUtils.hasText(entity.getPartnerType())) {
            entity.setPartnerType("CUSTOMER");
        }
        mapper.insert(entity);
    }

    public void update(Long id, ErpPartner entity) {
        getById(id);
        entity.setId(id);
        mapper.updateById(entity);
    }

    public void deleteByIds(String ids) {
        List<Long> idList = parseIds(ids);
        if (!idList.isEmpty()) {
            mapper.deleteBatchIds(idList);
        }
    }

    private List<Long> parseIds(String ids) {
        if (!StringUtils.hasText(ids)) {
            return java.util.Collections.emptyList();
        }
        return Arrays.stream(ids.split(","))
                .filter(StringUtils::hasText)
                .map(Long::valueOf)
                .collect(Collectors.toList());
    }
}
