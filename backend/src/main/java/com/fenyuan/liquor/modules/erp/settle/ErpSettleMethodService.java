package com.fenyuan.liquor.modules.erp.settle;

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
public class ErpSettleMethodService {

    private final ErpSettleMethodMapper mapper;

    public PageResult<ErpSettleMethod> page(long current, long size, String methodName) {
        Page<ErpSettleMethod> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpSettleMethod>()
                        .like(StrUtil.isNotBlank(methodName), ErpSettleMethod::getMethodName, methodName)
                        .orderByAsc(ErpSettleMethod::getMethodCode)
                        .orderByDesc(ErpSettleMethod::getId));
        return PageResult.of(page);
    }

    public ErpSettleMethod getById(Long id) {
        ErpSettleMethod entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("结算方式不存在");
        }
        return entity;
    }

    public void create(ErpSettleMethod entity) {
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (entity.getStatus() == null) {
            entity.setStatus(1);
        }
        mapper.insert(entity);
    }

    public void update(Long id, ErpSettleMethod entity) {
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
