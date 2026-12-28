package com.fenyuan.liquor.modules.erp.common;

import com.fenyuan.liquor.common.exception.BusinessException;
import org.springframework.util.StringUtils;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * 单据状态机：DRAFT → APPROVED → POSTED；任意未作废可 VOID。
 */
public final class ErpBillStatus {

    public static final String DRAFT = "DRAFT";
    public static final String APPROVED = "APPROVED";
    public static final String POSTED = "POSTED";
    public static final String VOID = "VOID";

    private static final Map<String, Set<String>> TRANSITIONS = new HashMap<>();

    static {
        TRANSITIONS.put(DRAFT, setOf(APPROVED, VOID));
        TRANSITIONS.put(APPROVED, setOf(POSTED, DRAFT, VOID));
        TRANSITIONS.put(POSTED, setOf(VOID));
        TRANSITIONS.put(VOID, Collections.<String>emptySet());
    }

    private ErpBillStatus() {
    }

    public static String normalize(String status) {
        if (!StringUtils.hasText(status)) {
            return DRAFT;
        }
        return status.trim().toUpperCase();
    }

    public static void assertTransition(String from, String to) {
        String src = normalize(from);
        String dst = normalize(to);
        if (src.equals(dst)) {
            return;
        }
        Set<String> allowed = TRANSITIONS.get(src);
        if (allowed == null || !allowed.contains(dst)) {
            throw new BusinessException("不允许从状态 " + label(src) + " 变更为 " + label(dst));
        }
    }

    public static boolean isEditable(String status) {
        String s = normalize(status);
        return DRAFT.equals(s) || APPROVED.equals(s);
    }

    public static boolean isDeletable(String status) {
        String s = normalize(status);
        return DRAFT.equals(s) || VOID.equals(s);
    }

    public static String label(String status) {
        switch (normalize(status)) {
            case DRAFT:
                return "草稿";
            case APPROVED:
                return "已审";
            case POSTED:
                return "过账";
            case VOID:
                return "作废";
            default:
                return status;
        }
    }

    private static Set<String> setOf(String... values) {
        return Collections.unmodifiableSet(new HashSet<>(Arrays.asList(values)));
    }
}
