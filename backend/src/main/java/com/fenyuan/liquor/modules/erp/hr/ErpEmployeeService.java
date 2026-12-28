package com.fenyuan.liquor.modules.erp.hr;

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
public class ErpEmployeeService {
    private final ErpEmployeeMapper mapper;

    public PageResult<ErpEmployee> page(long current, long size, String empName, String status) {
        return PageResult.of(mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpEmployee>()
                        .like(StrUtil.isNotBlank(empName), ErpEmployee::getEmpName, empName)
                        .eq(StrUtil.isNotBlank(status), ErpEmployee::getStatus, status)
                        .orderByDesc(ErpEmployee::getId)));
    }

    public ErpEmployee getById(Long id) {
        ErpEmployee e = mapper.selectById(id);
        if (e == null) throw new BusinessException("员工不存在");
        return e;
    }

    public void create(ErpEmployee e) {
        if (!StringUtils.hasText(e.getEmpName())) throw new BusinessException("姓名不能为空");
        if (!StringUtils.hasText(e.getStatus())) e.setStatus("ACTIVE");
        if (!StringUtils.hasText(e.getAccountSetName())) e.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        mapper.insert(e);
    }

    public void update(Long id, ErpEmployee e) {
        getById(id);
        e.setId(id);
        mapper.updateById(e);
    }

    public void deleteByIds(String ids) {
        List<Long> list = Arrays.stream(ids.split(",")).filter(StringUtils::hasText).map(Long::valueOf).collect(Collectors.toList());
        if (!list.isEmpty()) mapper.deleteBatchIds(list);
    }
}
