package com.fenyuan.liquor.modules.integration.dingtalk.contact.service;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.integration.dingtalk.auth.DingTalkAuthClient;
import com.fenyuan.liquor.modules.integration.dingtalk.auth.DingTalkAuthClient.ContactRow;
import com.fenyuan.liquor.modules.integration.dingtalk.auth.DingTalkAuthClient.ContactSyncSnapshot;
import com.fenyuan.liquor.modules.integration.dingtalk.config.DingTalkProperties;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.dto.DingTalkAuthorizeRequest;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.dto.DingTalkSyncResultVO;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.entity.DingTalkContact;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.mapper.DingTalkContactMapper;
import com.fenyuan.liquor.modules.system.user.entity.SysUser;
import com.fenyuan.liquor.modules.system.user.mapper.SysUserMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class DingTalkContactService {

    private static final long ROLE_ADMIN_ID = 1L;
    private static final long ROLE_USER_ID = 2L;

    private final DingTalkContactMapper contactMapper;
    private final DingTalkAuthClient dingTalkAuthClient;
    private final DingTalkProperties dingTalkProperties;
    private final SysUserMapper sysUserMapper;
    private final PasswordEncoder passwordEncoder;

    public PageResult<DingTalkContact> page(long current, long size, String name, Integer loginAllowed, Integer active) {
        Page<DingTalkContact> page = contactMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<DingTalkContact>()
                        .like(StrUtil.isNotBlank(name), DingTalkContact::getName, name)
                        .eq(loginAllowed != null, DingTalkContact::getLoginAllowed, loginAllowed)
                        .eq(active != null, DingTalkContact::getActive, active)
                        .orderByDesc(DingTalkContact::getLoginAllowed)
                        .orderByDesc(DingTalkContact::getIsAdmin)
                        .orderByAsc(DingTalkContact::getName));
        return PageResult.of(page);
    }

    @Transactional(rollbackFor = Exception.class)
    public DingTalkSyncResultVO syncFromDingTalk() {
        ContactSyncSnapshot snapshot = dingTalkAuthClient.fetchAllContacts();
        LocalDateTime now = LocalDateTime.now();
        Set<String> seen = new HashSet<>();
        int inserted = 0;
        int updated = 0;

        for (ContactRow row : snapshot.getUsers()) {
            if (!StringUtils.hasText(row.getDingUserId())) {
                continue;
            }
            seen.add(row.getDingUserId());
            DingTalkContact exist = contactMapper.selectOne(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getDingUserId, row.getDingUserId())
                    .last("LIMIT 1"));
            if (exist == null) {
                DingTalkContact neu = new DingTalkContact();
                fillFromRow(neu, row);
                neu.setLoginAllowed(0);
                neu.setIsAdmin(0);
                neu.setActive(1);
                neu.setLastSyncTime(now);
                neu.setCreateTime(now);
                neu.setUpdateTime(now);
                contactMapper.insert(neu);
                inserted++;
            } else {
                fillFromRow(exist, row);
                exist.setActive(1);
                exist.setLastSyncTime(now);
                exist.setUpdateTime(now);
                contactMapper.updateById(exist);
                updated++;
            }
        }

        int inactivated = 0;
        if (!seen.isEmpty()) {
            List<DingTalkContact> stale = contactMapper.selectList(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getActive, 1)
                    .notIn(DingTalkContact::getDingUserId, seen));
            for (DingTalkContact c : stale) {
                c.setActive(0);
                c.setLastSyncTime(now);
                contactMapper.updateById(c);
                inactivated++;
            }
        }

        int bootstrap = applyYmlBootstrapAuthorize();

        DingTalkSyncResultVO vo = new DingTalkSyncResultVO();
        vo.setDeptCount(snapshot.getDepartments() == null ? 0 : snapshot.getDepartments().size());
        vo.setUserCount(snapshot.getUsers() == null ? 0 : snapshot.getUsers().size());
        vo.setInserted(inserted);
        vo.setUpdated(updated);
        vo.setInactivated(inactivated);
        vo.setBootstrapAuthorized(bootstrap);
        log.info("钉钉通讯录同步完成: depts={}, users={}, +{}, ~{}, inactive={}, bootstrap={}",
                vo.getDeptCount(), vo.getUserCount(), inserted, updated, inactivated, bootstrap);
        return vo;
    }

    /**
     * 将 yml 初始白名单落到 DB（仅对尚未手动改过、login_allowed=0 的匹配姓名生效一次式补齐）。
     */
    private int applyYmlBootstrapAuthorize() {
        DingTalkProperties.Login login = dingTalkProperties.getLogin();
        if (login == null) {
            return 0;
        }
        Set<String> allowed = normalizeSet(login.getAllowedNames());
        Set<String> admins = normalizeSet(login.getAdminNames());
        Set<String> allowedIds = login.getAllowedUserIds() == null
                ? Collections.emptySet()
                : login.getAllowedUserIds().stream().filter(StringUtils::hasText).map(String::trim).collect(Collectors.toSet());
        if (allowed.isEmpty() && admins.isEmpty() && allowedIds.isEmpty()) {
            return 0;
        }

        int changed = 0;
        List<DingTalkContact> all = contactMapper.selectList(new LambdaQueryWrapper<DingTalkContact>()
                .eq(DingTalkContact::getActive, 1));
        for (DingTalkContact c : all) {
            boolean byId = StringUtils.hasText(c.getDingUserId()) && allowedIds.contains(c.getDingUserId());
            boolean byName = nameMatches(c.getName(), allowed) || nameMatches(c.getName(), admins);
            if (!byId && !byName) {
                continue;
            }
            boolean dirty = false;
            if (c.getLoginAllowed() == null || c.getLoginAllowed() != 1) {
                c.setLoginAllowed(1);
                dirty = true;
            }
            if (nameMatches(c.getName(), admins) && (c.getIsAdmin() == null || c.getIsAdmin() != 1)) {
                c.setIsAdmin(1);
                dirty = true;
            }
            if (dirty) {
                if (c.getRemark() == null) {
                    c.setRemark("yml初始白名单");
                }
                contactMapper.updateById(c);
                changed++;
            }
        }
        return changed;
    }

    @Transactional(rollbackFor = Exception.class)
    public void authorize(Long id, DingTalkAuthorizeRequest request) {
        if (id == null) {
            throw new BusinessException(400, "联系人ID不能为空");
        }
        DingTalkContact contact = contactMapper.selectById(id);
        if (contact == null) {
            throw new BusinessException(404, "联系人不存在");
        }
        applyAuthorize(contact, request.getLoginAllowed(), request.getIsAdmin());
    }

    @Transactional(rollbackFor = Exception.class)
    public void batchAuthorize(DingTalkAuthorizeRequest request) {
        if (request.getIds() == null || request.getIds().isEmpty()) {
            throw new BusinessException(400, "请选择联系人");
        }
        for (Long id : request.getIds()) {
            DingTalkContact contact = contactMapper.selectById(id);
            if (contact == null) {
                continue;
            }
            applyAuthorize(contact, request.getLoginAllowed(), request.getIsAdmin());
        }
    }

    private void applyAuthorize(DingTalkContact contact, Integer loginAllowed, Integer isAdmin) {
        if (loginAllowed != null) {
            contact.setLoginAllowed(loginAllowed == 1 ? 1 : 0);
            if (loginAllowed != 1) {
                // 取消登录时同时取消超管标记
                contact.setIsAdmin(0);
            }
        }
        if (isAdmin != null && (loginAllowed == null || loginAllowed == 1 || contact.getLoginAllowed() != null && contact.getLoginAllowed() == 1)) {
            contact.setIsAdmin(isAdmin == 1 ? 1 : 0);
            if (isAdmin == 1) {
                contact.setLoginAllowed(1);
            }
        }
        contactMapper.updateById(contact);

        if (contact.getLoginAllowed() != null && contact.getLoginAllowed() == 1) {
            syncLocalSysUser(contact);
        } else {
            // 取消授权：不停用本地账号密码登录，仅解绑超管可选；此处仅记录 ding 侧授权
            log.info("取消钉钉登录授权: dingUserId={}, name={}", contact.getDingUserId(), contact.getName());
        }
    }

    private void syncLocalSysUser(DingTalkContact contact) {
        boolean admin = contact.getIsAdmin() != null && contact.getIsAdmin() == 1;
        SysUser user = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getDingUserId, contact.getDingUserId())
                .last("LIMIT 1"));
        if (user == null && StringUtils.hasText(contact.getName())) {
            user = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>()
                    .and(w -> w.eq(SysUser::getRealName, contact.getName())
                            .or().eq(SysUser::getNickname, contact.getName()))
                    .last("LIMIT 1"));
        }
        if (user == null) {
            user = new SysUser();
            user.setUsername(buildDingUsername(contact.getDingUserId()));
            user.setPassword(passwordEncoder.encode(UUID.randomUUID().toString()));
            user.setNickname(contact.getName());
            user.setRealName(contact.getName());
            user.setPhone(contact.getMobile());
            user.setAvatar(contact.getAvatar());
            user.setStatus(1);
            user.setIsAdmin(admin ? 1 : 0);
            user.setDingUserId(contact.getDingUserId());
            user.setRemark("钉钉通讯录授权开户");
            sysUserMapper.insert(user);
            sysUserMapper.insertUserRoles(user.getId(),
                    Collections.singletonList(admin ? ROLE_ADMIN_ID : ROLE_USER_ID));
            return;
        }

        SysUser patch = new SysUser();
        patch.setId(user.getId());
        patch.setDingUserId(contact.getDingUserId());
        if (StringUtils.hasText(contact.getName())) {
            patch.setRealName(contact.getName());
            if (!StringUtils.hasText(user.getNickname())) {
                patch.setNickname(contact.getName());
            }
        }
        if (StringUtils.hasText(contact.getMobile()) && !StringUtils.hasText(user.getPhone())) {
            patch.setPhone(contact.getMobile());
        }
        if (StringUtils.hasText(contact.getAvatar()) && !StringUtils.hasText(user.getAvatar())) {
            patch.setAvatar(contact.getAvatar());
        }
        if (admin) {
            patch.setIsAdmin(1);
        }
        sysUserMapper.updateById(patch);

        List<Long> roleIds = sysUserMapper.selectRoleIdsByUserId(user.getId());
        if (admin && (roleIds == null || !roleIds.contains(ROLE_ADMIN_ID))) {
            sysUserMapper.insertUserRoles(user.getId(), Collections.singletonList(ROLE_ADMIN_ID));
        } else if (!admin && (roleIds == null || roleIds.isEmpty())) {
            sysUserMapper.insertUserRoles(user.getId(), Collections.singletonList(ROLE_USER_ID));
        }
    }

    public boolean isLoginAllowed(String dingUserId, String name) {
        if (StringUtils.hasText(dingUserId)) {
            Long count = contactMapper.selectCount(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getDingUserId, dingUserId.trim())
                    .eq(DingTalkContact::getLoginAllowed, 1)
                    .eq(DingTalkContact::getActive, 1));
            if (count != null && count > 0) {
                return true;
            }
        }
        if (StringUtils.hasText(name)) {
            List<DingTalkContact> list = contactMapper.selectList(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getLoginAllowed, 1)
                    .eq(DingTalkContact::getActive, 1));
            for (DingTalkContact c : list) {
                if (namesEqual(c.getName(), name)) {
                    return true;
                }
            }
        }
        return false;
    }

    public boolean isContactAdmin(String dingUserId, String name) {
        if (StringUtils.hasText(dingUserId)) {
            DingTalkContact c = contactMapper.selectOne(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getDingUserId, dingUserId.trim())
                    .eq(DingTalkContact::getLoginAllowed, 1)
                    .eq(DingTalkContact::getIsAdmin, 1)
                    .eq(DingTalkContact::getActive, 1)
                    .last("LIMIT 1"));
            if (c != null) {
                return true;
            }
        }
        if (StringUtils.hasText(name)) {
            List<DingTalkContact> list = contactMapper.selectList(new LambdaQueryWrapper<DingTalkContact>()
                    .eq(DingTalkContact::getLoginAllowed, 1)
                    .eq(DingTalkContact::getIsAdmin, 1)
                    .eq(DingTalkContact::getActive, 1));
            for (DingTalkContact c : list) {
                if (namesEqual(c.getName(), name)) {
                    return true;
                }
            }
        }
        return false;
    }

    /** 是否已有任意一条 DB 授权记录（用于决定是否仍回退 yml） */
    public boolean hasAnyAuthorized() {
        Long count = contactMapper.selectCount(new LambdaQueryWrapper<DingTalkContact>()
                .eq(DingTalkContact::getLoginAllowed, 1));
        return count != null && count > 0;
    }

    private static void fillFromRow(DingTalkContact target, ContactRow row) {
        target.setDingUserId(row.getDingUserId());
        target.setUnionId(row.getUnionId());
        target.setName(row.getName());
        target.setMobile(row.getMobile());
        target.setAvatar(row.getAvatar());
        target.setTitle(row.getTitle());
        target.setDeptId(row.getDeptId());
        target.setDeptName(row.getDeptName());
    }

    private static Set<String> normalizeSet(List<String> names) {
        if (names == null || names.isEmpty()) {
            return Collections.emptySet();
        }
        return names.stream()
                .filter(StringUtils::hasText)
                .map(DingTalkContactService::normalizeName)
                .collect(Collectors.toSet());
    }

    private static boolean nameMatches(String name, Set<String> set) {
        if (set == null || set.isEmpty()) {
            return false;
        }
        String n = normalizeName(name);
        if (!StringUtils.hasText(n)) {
            return false;
        }
        for (String a : set) {
            if (n.equals(a) || n.contains(a) || a.contains(n)) {
                return true;
            }
        }
        return false;
    }

    private static boolean namesEqual(String a, String b) {
        String na = normalizeName(a);
        String nb = normalizeName(b);
        if (!StringUtils.hasText(na) || !StringUtils.hasText(nb)) {
            return false;
        }
        return na.equals(nb) || na.contains(nb) || nb.contains(na);
    }

    private static String normalizeName(String name) {
        if (name == null) {
            return "";
        }
        return name.trim().replace(" ", "").toLowerCase(Locale.ROOT);
    }

    private static String buildDingUsername(String dingUserId) {
        String raw = dingUserId == null ? "unknown" : dingUserId.replaceAll("[^a-zA-Z0-9_\\-]", "_");
        String username = "dd_" + raw;
        return username.length() > 50 ? username.substring(0, 50) : username;
    }
}
