package com.fenyuan.liquor.modules.erp.asset;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ErpAssetService {
    private final ErpAssetMapper mapper;

    public PageResult<ErpAsset> page(long current, long size, String assetName, String status) {
        return PageResult.of(mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpAsset>()
                        .like(StrUtil.isNotBlank(assetName), ErpAsset::getAssetName, assetName)
                        .eq(StrUtil.isNotBlank(status), ErpAsset::getStatus, status)
                        .orderByDesc(ErpAsset::getId)));
    }

    public ErpAsset getById(Long id) {
        ErpAsset e = mapper.selectById(id);
        if (e == null) throw new BusinessException("资产不存在");
        return e;
    }

    public void create(ErpAsset e) {
        if (!StringUtils.hasText(e.getAssetName())) throw new BusinessException("资产名称不能为空");
        if (!StringUtils.hasText(e.getStatus())) e.setStatus("IN_USE");
        if (e.getQty() == null) e.setQty(BigDecimal.ONE);
        if (!StringUtils.hasText(e.getAccountSetName())) e.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        mapper.insert(e);
    }

    public void update(Long id, ErpAsset e) {
        getById(id);
        e.setId(id);
        mapper.updateById(e);
    }

    public void deleteByIds(String ids) {
        List<Long> list = Arrays.stream(ids.split(",")).filter(StringUtils::hasText).map(Long::valueOf).collect(Collectors.toList());
        if (!list.isEmpty()) mapper.deleteBatchIds(list);
    }
}
