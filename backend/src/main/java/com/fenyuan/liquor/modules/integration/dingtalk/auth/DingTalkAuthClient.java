package com.fenyuan.liquor.modules.integration.dingtalk.auth;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.modules.integration.dingtalk.config.DingTalkProperties;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;

/**
 * 企业内部应用：免登身份解析 + 通讯录部门/成员拉取。
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class DingTalkAuthClient {

    private static final String TOKEN_URL = "https://oapi.dingtalk.com/gettoken";
    private static final String GET_USERINFO_URL = "https://oapi.dingtalk.com/topapi/v2/user/getuserinfo";
    private static final String GET_USER_URL = "https://oapi.dingtalk.com/topapi/v2/user/get";
    private static final String LIST_SUB_DEPT_URL = "https://oapi.dingtalk.com/topapi/v2/department/listsub";
    private static final String LIST_USER_URL = "https://oapi.dingtalk.com/topapi/v2/user/list";

    private final DingTalkProperties properties;
    private final ObjectMapper objectMapper;
    private final RestTemplate restTemplate = new RestTemplate();

    private final AtomicReference<CachedToken> cachedToken = new AtomicReference<>();

    public DingTalkUserProfile resolveByAuthCode(String authCode) {
        if (!StringUtils.hasText(authCode)) {
            throw new BusinessException(400, "钉钉授权码不能为空");
        }
        String accessToken = getAccessToken();
        JsonNode userInfo = postOpenApi(GET_USERINFO_URL, accessToken, mapOf("code", authCode.trim()));
        String userId = text(userInfo, "userid");
        if (!StringUtils.hasText(userId)) {
            throw new BusinessException(401, "无法解析钉钉用户身份");
        }
        String nameFromCode = text(userInfo, "name");
        String unionId = text(userInfo, "unionid");

        JsonNode detail = postOpenApi(GET_USER_URL, accessToken, mapOf("userid", userId, "language", "zh_CN"));
        String name = firstNonBlank(text(detail, "name"), nameFromCode, userId);
        String avatar = text(detail, "avatar");
        String mobile = text(detail, "mobile");
        if (!StringUtils.hasText(unionId)) {
            unionId = text(detail, "unionid");
        }
        return new DingTalkUserProfile(userId, unionId, name, avatar, mobile);
    }

    /**
     * 拉取授权范围内全部部门（含根部门 1）及成员详情，按 userid 去重。
     */
    public ContactSyncSnapshot fetchAllContacts() {
        String accessToken = getAccessToken();
        Map<Long, String> deptNames = new LinkedHashMap<>();
        deptNames.put(1L, "根部门");
        collectDepartments(accessToken, 1L, deptNames);

        Map<String, ContactRow> users = new LinkedHashMap<>();
        for (Map.Entry<Long, String> dept : deptNames.entrySet()) {
            listUsersByDept(accessToken, dept.getKey(), dept.getValue(), users);
        }
        ContactSyncSnapshot snapshot = new ContactSyncSnapshot();
        snapshot.setDepartments(deptNames);
        snapshot.setUsers(new ArrayList<>(users.values()));
        return snapshot;
    }

    private void collectDepartments(String accessToken, long parentDeptId, Map<Long, String> out) {
        JsonNode result = postOpenApi(LIST_SUB_DEPT_URL, accessToken,
                mapOf("dept_id", parentDeptId, "language", "zh_CN"));
        if (result == null || !result.isArray()) {
            return;
        }
        for (JsonNode node : result) {
            long deptId = node.path("dept_id").asLong(0);
            if (deptId <= 0 || deptId == -7) {
                continue;
            }
            String name = text(node, "name");
            out.put(deptId, StringUtils.hasText(name) ? name : String.valueOf(deptId));
            collectDepartments(accessToken, deptId, out);
        }
    }

    private void listUsersByDept(String accessToken, long deptId, String deptName, Map<String, ContactRow> users) {
        long cursor = 0;
        boolean hasMore = true;
        while (hasMore) {
            JsonNode result = postOpenApi(LIST_USER_URL, accessToken, mapOf(
                    "dept_id", deptId,
                    "cursor", cursor,
                    "size", 100,
                    "language", "zh_CN"
            ));
            JsonNode list = result.path("list");
            if (list != null && list.isArray()) {
                for (JsonNode node : list) {
                    String userId = text(node, "userid");
                    if (!StringUtils.hasText(userId)) {
                        continue;
                    }
                    ContactRow row = users.get(userId);
                    if (row == null) {
                        row = new ContactRow();
                        row.setDingUserId(userId);
                        row.setUnionId(text(node, "unionid"));
                        row.setName(text(node, "name"));
                        row.setMobile(text(node, "mobile"));
                        row.setAvatar(text(node, "avatar"));
                        row.setTitle(firstNonBlank(text(node, "title"), text(node, "position")));
                        row.setDeptId(deptId);
                        row.setDeptName(deptName);
                        users.put(userId, row);
                    } else if (!StringUtils.hasText(row.getDeptName()) && StringUtils.hasText(deptName)) {
                        row.setDeptId(deptId);
                        row.setDeptName(deptName);
                    }
                }
            }
            hasMore = result.path("has_more").asBoolean(false);
            cursor = result.path("next_cursor").asLong(0);
            if (!hasMore) {
                break;
            }
        }
    }

    public String getAccessToken() {
        CachedToken current = cachedToken.get();
        long now = System.currentTimeMillis();
        if (current != null && now < current.expireAtMs) {
            return current.token;
        }
        synchronized (this) {
            current = cachedToken.get();
            now = System.currentTimeMillis();
            if (current != null && now < current.expireAtMs) {
                return current.token;
            }
            if (!StringUtils.hasText(properties.getClientId()) || !StringUtils.hasText(properties.getClientSecret())) {
                throw new BusinessException(500, "钉钉应用凭证未配置");
            }
            String url = UriComponentsBuilder.fromHttpUrl(TOKEN_URL)
                    .queryParam("appkey", properties.getClientId())
                    .queryParam("appsecret", properties.getClientSecret())
                    .toUriString();
            try {
                String body = restTemplate.getForObject(url, String.class);
                JsonNode root = objectMapper.readTree(body);
                int err = root.path("errcode").asInt(-1);
                if (err != 0) {
                    log.warn("获取钉钉 access_token 失败: {}", body);
                    throw new BusinessException(502, "获取钉钉凭证失败: " + root.path("errmsg").asText("unknown"));
                }
                String token = root.path("access_token").asText();
                int expiresIn = root.path("expires_in").asInt(7200);
                long expireAt = System.currentTimeMillis() + Math.max(60, expiresIn - 300) * 1000L;
                cachedToken.set(new CachedToken(token, expireAt));
                return token;
            } catch (BusinessException e) {
                throw e;
            } catch (Exception e) {
                log.error("获取钉钉 access_token 异常: {}", e.getMessage());
                throw new BusinessException(502, "无法连接钉钉开放平台");
            }
        }
    }

    private JsonNode postOpenApi(String baseUrl, String accessToken, Map<String, Object> body) {
        String url = UriComponentsBuilder.fromHttpUrl(baseUrl)
                .queryParam("access_token", accessToken)
                .toUriString();
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            String resp = restTemplate.postForObject(url, new HttpEntity<>(body, headers), String.class);
            JsonNode root = objectMapper.readTree(resp);
            int err = root.path("errcode").asInt(-1);
            if (err != 0) {
                log.warn("钉钉接口失败 url={}, body={}, resp={}", baseUrl, body, resp);
                throw new BusinessException(502, "钉钉接口调用失败: " + root.path("errmsg").asText("unknown"));
            }
            return root.path("result");
        } catch (BusinessException e) {
            throw e;
        } catch (Exception e) {
            log.error("钉钉接口异常 url={}, err={}", baseUrl, e.getMessage());
            throw new BusinessException(502, "钉钉接口调用异常");
        }
    }

    private static Map<String, Object> mapOf(Object... kv) {
        Map<String, Object> map = new HashMap<>();
        for (int i = 0; i + 1 < kv.length; i += 2) {
            map.put(String.valueOf(kv[i]), kv[i + 1]);
        }
        return map;
    }

    private static String text(JsonNode node, String field) {
        if (node == null || node.isMissingNode() || node.isNull()) {
            return "";
        }
        JsonNode value = node.get(field);
        return value == null || value.isNull() ? "" : value.asText("").trim();
    }

    private static String firstNonBlank(String... values) {
        if (values == null) {
            return "";
        }
        for (String v : values) {
            if (StringUtils.hasText(v)) {
                return v.trim();
            }
        }
        return "";
    }

    @lombok.Data
    public static class ContactSyncSnapshot {
        private Map<Long, String> departments = new LinkedHashMap<>();
        private List<ContactRow> users = new ArrayList<>();
    }

    @lombok.Data
    public static class ContactRow {
        private String dingUserId;
        private String unionId;
        private String name;
        private String mobile;
        private String avatar;
        private String title;
        private Long deptId;
        private String deptName;
    }

    private static final class CachedToken {
        private final String token;
        private final long expireAtMs;

        private CachedToken(String token, long expireAtMs) {
            this.token = token;
            this.expireAtMs = expireAtMs;
        }
    }
}
