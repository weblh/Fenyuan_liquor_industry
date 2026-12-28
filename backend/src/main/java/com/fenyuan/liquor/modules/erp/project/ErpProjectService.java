package com.fenyuan.liquor.modules.erp.project;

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
public class ErpProjectService {
    private final ErpProjectMapper mapper;

    public PageResult<ErpProject> page(long current, long size, String projectName, String status) {
        return PageResult.of(mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpProject>()
                        .like(StrUtil.isNotBlank(projectName), ErpProject::getProjectName, projectName)
                        .eq(StrUtil.isNotBlank(status), ErpProject::getStatus, status)
                        .orderByDesc(ErpProject::getId)));
    }

    public ErpProject getById(Long id) {
        ErpProject e = mapper.selectById(id);
        if (e == null) throw new BusinessException("项目不存在");
        return e;
    }

    public void create(ErpProject e) {
        if (!StringUtils.hasText(e.getProjectName())) throw new BusinessException("项目名称不能为空");
        if (!StringUtils.hasText(e.getStatus())) e.setStatus("OPEN");
        if (!StringUtils.hasText(e.getAccountSetName())) e.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        mapper.insert(e);
    }

    public void update(Long id, ErpProject e) {
        getById(id);
        e.setId(id);
        mapper.updateById(e);
    }

    public void deleteByIds(String ids) {
        List<Long> list = Arrays.stream(ids.split(",")).filter(StringUtils::hasText).map(Long::valueOf).collect(Collectors.toList());
        if (!list.isEmpty()) mapper.deleteBatchIds(list);
    }
}
