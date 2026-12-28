package com.fenyuan.liquor.modules.auth.service;

import cn.hutool.captcha.CaptchaUtil;
import cn.hutool.captcha.LineCaptcha;
import cn.hutool.core.util.IdUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.common.config.HubDashboardProperties;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.hub.FengchiIdentityClient;
import com.fenyuan.liquor.common.utils.JwtUtils;
import com.fenyuan.liquor.common.utils.SecurityUtils;
import com.fenyuan.liquor.modules.auth.dto.CaptchaResponse;
import com.fenyuan.liquor.modules.auth.dto.DashboardExchangeRequest;
import com.fenyuan.liquor.modules.auth.dto.DingTalkConfigVO;
import com.fenyuan.liquor.modules.auth.dto.DingTalkLoginRequest;
import com.fenyuan.liquor.modules.auth.dto.LoginRequest;
import com.fenyuan.liquor.modules.auth.dto.LoginResponse;
import com.fenyuan.liquor.modules.auth.dto.UserInfoVO;
import com.fenyuan.liquor.modules.integration.dingtalk.auth.DingTalkAuthClient;
import com.fenyuan.liquor.modules.integration.dingtalk.auth.DingTalkUserProfile;
import com.fenyuan.liquor.modules.integration.dingtalk.config.DingTalkProperties;
import com.fenyuan.liquor.modules.integration.dingtalk.contact.service.DingTalkContactService;
import com.fenyuan.liquor.modules.monitor.log.entity.SysLoginLog;
import com.fenyuan.liquor.modules.monitor.log.mapper.SysLoginLogMapper;
import com.fenyuan.liquor.modules.system.user.entity.SysUser;
import com.fenyuan.liquor.modules.system.user.mapper.SysUserMapper;
import com.fenyuan.liquor.security.LoginUser;
import com.fenyuan.liquor.security.UserDetailsServiceImpl;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import javax.servlet.http.HttpServletRequest;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

    private static final long ROLE_ADMIN_ID = 1L;
    private static final long ROLE_USER_ID = 2L;

    private final AuthenticationManager authenticationManager;
    private final JwtUtils jwtUtils;
    private final SysUserMapper sysUserMapper;
    private final SysLoginLogMapper sysLoginLogMapper;
    private final HubDashboardProperties hubDashboardProperties;
    private final FengchiIdentityClient fengchiIdentityClient;
    private final UserDetailsServiceImpl userDetailsService;
    private final DingTalkProperties dingTalkProperties;
    private final DingTalkAuthClient dingTalkAuthClient;
    private final DingTalkContactService dingTalkContactService;
    private final PasswordEncoder passwordEncoder;

    private final Map<String, String> captchaStore = new ConcurrentHashMap<>();

    public CaptchaResponse createCaptcha() {
        LineCaptcha captcha = CaptchaUtil.createLineCaptcha(120, 40, 4, 20);
        String key = IdUtil.simpleUUID();
        captchaStore.put(key, captcha.getCode());
        CaptchaResponse response = new CaptchaResponse();
        response.setCaptchaKey(key);
        response.setCaptchaImage("data:image/png;base64," + captcha.getImageBase64());
        return response;
    }

    public LoginResponse login(LoginRequest request, HttpServletRequest httpRequest) {
        String code = captchaStore.remove(request.getCaptchaKey());
        if (code == null || !code.equalsIgnoreCase(request.getCaptcha())) {
            saveLoginLog(request.getUsername(), null, 0, "验证码错误", httpRequest);
            throw new BusinessException(400, "验证码错误或已过期");
        }
        try {
            Authentication authentication = authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(request.getUsername(), request.getPassword()));
            LoginUser loginUser = (LoginUser) authentication.getPrincipal();
            String token = jwtUtils.generateToken(loginUser.getUserId(), loginUser.getUsername());

            SysUser update = new SysUser();
            update.setId(loginUser.getUserId());
            update.setLoginIp(httpRequest.getRemoteAddr());
            update.setLoginDate(LocalDateTime.now());
            sysUserMapper.updateById(update);

            saveLoginLog(loginUser.getUsername(), loginUser.getUserId(), 1, "登录成功", httpRequest);

            LoginResponse response = new LoginResponse();
            response.setToken(token);
            response.setUserInfo(toUserInfo(loginUser));
            return response;
        } catch (BadCredentialsException e) {
            saveLoginLog(request.getUsername(), null, 0, "用户名或密码错误", httpRequest);
            throw new BusinessException(401, "用户名或密码错误");
        }
    }

    public void logout() {
        // JWT 无状态，前端删除 token 即可
    }

    public LoginResponse refresh() {
        LoginUser loginUser = SecurityUtils.getLoginUser();
        if (loginUser == null) {
            throw new BusinessException(401, "未登录");
        }
        String token = jwtUtils.generateToken(loginUser.getUserId(), loginUser.getUsername());
        LoginResponse response = new LoginResponse();
        response.setToken(token);
        response.setUserInfo(toUserInfo(loginUser));
        return response;
    }

    public UserInfoVO info() {
        LoginUser loginUser = SecurityUtils.getLoginUser();
        if (loginUser == null) {
            throw new BusinessException(401, "未登录");
        }
        SysUser user = sysUserMapper.selectById(loginUser.getUserId());
        UserInfoVO vo = toUserInfo(loginUser);
        if (user != null) {
            vo.setNickname(user.getNickname());
            vo.setRealName(user.getRealName());
            vo.setEmail(user.getEmail());
            vo.setPhone(user.getPhone());
            vo.setAvatar(user.getAvatar());
            vo.setDeptId(user.getDeptId());
            vo.setDingtalkUserId(user.getDingUserId());
        }
        return vo;
    }

    /**
     * 广州总大屏：校验丰驰登录身份后，为本系统展示账号签发 JWT。
     */
    public LoginResponse dashboardExchange(DashboardExchangeRequest request, HttpServletRequest httpRequest) {
        fengchiIdentityClient.assertHubAllowed(request.getFengchiToken());

        String displayUsername = hubDashboardProperties.getDisplayUsername();
        SysUser user = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getUsername, displayUsername)
                .last("LIMIT 1"));
        if (user == null) {
            throw new BusinessException(500, "展示账号不存在: " + displayUsername);
        }
        if (user.getStatus() != null && user.getStatus() == 0) {
            throw new BusinessException(403, "展示账号已停用");
        }

        LoginUser loginUser = (LoginUser) userDetailsService.loadUserByUsername(user.getUsername());
        String token = jwtUtils.generateToken(loginUser.getUserId(), loginUser.getUsername());

        saveLoginLog(loginUser.getUsername(), loginUser.getUserId(), 1,
                "总大屏换发登录" + (request.getClient() == null ? "" : ("/" + request.getClient())),
                httpRequest);

        LoginResponse response = new LoginResponse();
        response.setToken(token);
        response.setUserInfo(toUserInfo(loginUser));
        return response;
    }

    public DingTalkConfigVO dingtalkConfig() {
        DingTalkConfigVO vo = new DingTalkConfigVO();
        DingTalkProperties.Login login = dingTalkProperties.getLogin();
        vo.setEnabled(login != null && login.isEnabled());
        vo.setCorpId(dingTalkProperties.getCorpId());
        vo.setClientId(dingTalkProperties.getClientId());
        return vo;
    }

    /**
     * 钉钉 H5 免登：仅通讯录白名单可进入；张丹枫等 admin-names 记为超管。
     */
    @Transactional(rollbackFor = Exception.class)
    public LoginResponse dingtalkLogin(DingTalkLoginRequest request, HttpServletRequest httpRequest) {
        DingTalkProperties.Login loginCfg = dingTalkProperties.getLogin();
        if (loginCfg == null || !loginCfg.isEnabled()) {
            throw new BusinessException(403, "钉钉免登未启用");
        }

        DingTalkUserProfile profile = dingTalkAuthClient.resolveByAuthCode(request.getAuthCode());
        if (!isDingTalkAllowed(profile, loginCfg)) {
            log.warn("钉钉免登拒绝非白名单用户: userId={}, name={}", profile.getUserId(), profile.getName());
            saveLoginLog(profile.getName(), null, 0, "钉钉免登无权限", httpRequest);
            throw new BusinessException(403, "无权限");
        }

        boolean admin = isDingTalkAdmin(profile, loginCfg);
        SysUser user = findOrProvisionDingTalkUser(profile, admin);
        if (user.getStatus() != null && user.getStatus() == 0) {
            throw new BusinessException(403, "账号已停用");
        }

        LoginUser loginUser = (LoginUser) userDetailsService.loadUserByUsername(user.getUsername());
        String token = jwtUtils.generateToken(loginUser.getUserId(), loginUser.getUsername());

        SysUser update = new SysUser();
        update.setId(loginUser.getUserId());
        update.setLoginIp(httpRequest.getRemoteAddr());
        update.setLoginDate(LocalDateTime.now());
        if (StringUtils.hasText(profile.getAvatar()) && !StringUtils.hasText(user.getAvatar())) {
            update.setAvatar(profile.getAvatar());
        }
        sysUserMapper.updateById(update);

        saveLoginLog(loginUser.getUsername(), loginUser.getUserId(), 1,
                "钉钉免登/" + profile.getName(), httpRequest);

        LoginResponse response = new LoginResponse();
        response.setToken(token);
        response.setUserInfo(toUserInfo(loginUser));
        return response;
    }

    private boolean isDingTalkAllowed(DingTalkUserProfile profile, DingTalkProperties.Login loginCfg) {
        // 优先：管理页同步后的 DB 授权
        if (dingTalkContactService.isLoginAllowed(profile.getUserId(), profile.getName())) {
            return true;
        }
        // 已有任意 DB 授权时，不再用 yml 放行未授权人员
        if (dingTalkContactService.hasAnyAuthorized()) {
            return false;
        }
        // 冷启动回退：yml 白名单
        String userId = profile.getUserId() == null ? "" : profile.getUserId().trim();
        for (String allowedId : safeList(loginCfg.getAllowedUserIds())) {
            if (StringUtils.hasText(allowedId) && allowedId.trim().equals(userId)) {
                return true;
            }
        }
        return nameInList(profile.getName(), loginCfg.getAllowedNames());
    }

    private boolean isDingTalkAdmin(DingTalkUserProfile profile, DingTalkProperties.Login loginCfg) {
        if (dingTalkContactService.isContactAdmin(profile.getUserId(), profile.getName())) {
            return true;
        }
        return nameInList(profile.getName(), loginCfg.getAdminNames());
    }

    private boolean nameInList(String name, List<String> names) {
        String norm = normalizeName(name);
        if (!StringUtils.hasText(norm)) {
            return false;
        }
        for (String allowed : safeList(names)) {
            String a = normalizeName(allowed);
            if (!StringUtils.hasText(a)) {
                continue;
            }
            if (norm.equals(a) || norm.contains(a) || a.contains(norm)) {
                return true;
            }
        }
        return false;
    }

    private static String normalizeName(String name) {
        if (name == null) {
            return "";
        }
        return name.trim().replace(" ", "").toLowerCase(Locale.ROOT);
    }

    private static List<String> safeList(List<String> list) {
        return list == null ? Collections.emptyList() : list;
    }

    private SysUser findOrProvisionDingTalkUser(DingTalkUserProfile profile, boolean admin) {
        SysUser byDingId = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getDingUserId, profile.getUserId())
                .last("LIMIT 1"));
        if (byDingId != null) {
            return ensureDingTalkRoles(byDingId, admin, profile);
        }

        // 兼容：按真实姓名匹配已有账号并绑定 ding_user_id
        if (StringUtils.hasText(profile.getName())) {
            SysUser byName = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>()
                    .and(w -> w.eq(SysUser::getRealName, profile.getName())
                            .or().eq(SysUser::getNickname, profile.getName()))
                    .last("LIMIT 1"));
            if (byName != null) {
                byName.setDingUserId(profile.getUserId());
                if (admin && (byName.getIsAdmin() == null || byName.getIsAdmin() != 1)) {
                    byName.setIsAdmin(1);
                }
                if (StringUtils.hasText(profile.getMobile()) && !StringUtils.hasText(byName.getPhone())) {
                    byName.setPhone(profile.getMobile());
                }
                if (StringUtils.hasText(profile.getAvatar()) && !StringUtils.hasText(byName.getAvatar())) {
                    byName.setAvatar(profile.getAvatar());
                }
                sysUserMapper.updateById(byName);
                return ensureDingTalkRoles(byName, admin, profile);
            }
        }

        SysUser user = new SysUser();
        user.setUsername(buildDingUsername(profile.getUserId()));
        user.setPassword(passwordEncoder.encode(UUID.randomUUID().toString()));
        user.setNickname(profile.getName());
        user.setRealName(profile.getName());
        user.setPhone(profile.getMobile());
        user.setAvatar(profile.getAvatar());
        user.setStatus(1);
        user.setIsAdmin(admin ? 1 : 0);
        user.setDingUserId(profile.getUserId());
        user.setRemark("钉钉免登自动开户");
        sysUserMapper.insert(user);

        long roleId = admin ? ROLE_ADMIN_ID : ROLE_USER_ID;
        sysUserMapper.insertUserRoles(user.getId(), Collections.singletonList(roleId));
        return user;
    }

    private SysUser ensureDingTalkRoles(SysUser user, boolean admin, DingTalkUserProfile profile) {
        if (admin && (user.getIsAdmin() == null || user.getIsAdmin() != 1)) {
            SysUser patch = new SysUser();
            patch.setId(user.getId());
            patch.setIsAdmin(1);
            sysUserMapper.updateById(patch);
            user.setIsAdmin(1);
        }
        List<Long> roleIds = sysUserMapper.selectRoleIdsByUserId(user.getId());
        if (admin) {
            if (roleIds == null || !roleIds.contains(ROLE_ADMIN_ID)) {
                sysUserMapper.insertUserRoles(user.getId(), Collections.singletonList(ROLE_ADMIN_ID));
            }
        } else if (roleIds == null || roleIds.isEmpty()) {
            sysUserMapper.insertUserRoles(user.getId(), Collections.singletonList(ROLE_USER_ID));
        }
        if (StringUtils.hasText(profile.getName())
                && (!StringUtils.hasText(user.getRealName()) || !profile.getName().equals(user.getRealName()))) {
            SysUser namePatch = new SysUser();
            namePatch.setId(user.getId());
            namePatch.setRealName(profile.getName());
            if (!StringUtils.hasText(user.getNickname())) {
                namePatch.setNickname(profile.getName());
            }
            sysUserMapper.updateById(namePatch);
        }
        return user;
    }

    private static String buildDingUsername(String dingUserId) {
        String raw = dingUserId == null ? "unknown" : dingUserId.replaceAll("[^a-zA-Z0-9_\\-]", "_");
        String username = "dd_" + raw;
        if (username.length() > 50) {
            username = username.substring(0, 50);
        }
        return username;
    }

    private UserInfoVO toUserInfo(LoginUser loginUser) {
        UserInfoVO vo = new UserInfoVO();
        vo.setId(loginUser.getUserId());
        vo.setUsername(loginUser.getUsername());
        vo.setIsAdmin(loginUser.getIsAdmin());
        vo.setRoles(loginUser.getRoles());
        vo.setPermissions(loginUser.getPermissions());
        SysUser user = sysUserMapper.selectById(loginUser.getUserId());
        if (user != null) {
            vo.setNickname(user.getNickname());
            vo.setRealName(user.getRealName());
            vo.setEmail(user.getEmail());
            vo.setPhone(user.getPhone());
            vo.setAvatar(user.getAvatar());
            vo.setDeptId(user.getDeptId());
            vo.setDingtalkUserId(user.getDingUserId());
        }
        return vo;
    }

    private void saveLoginLog(String username, Long userId, int status, String msg, HttpServletRequest request) {
        SysLoginLog log = new SysLoginLog();
        log.setUsername(username);
        log.setUserId(userId);
        log.setStatus(status);
        log.setMsg(msg);
        log.setIp(request.getRemoteAddr());
        log.setLoginTime(LocalDateTime.now());
        sysLoginLogMapper.insert(log);
    }
}
