package com.fenyuan.liquor.modules.erp.reconcile;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.config.CmCloudProperties;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.bill.ErpBillMapper;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillStatus;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class ErpReconcileService {

    private static final Map<String, String> ARAP_LABELS = new LinkedHashMap<>();
    private static final List<String> LOCAL_ONLY_BILLS = Arrays.asList(
            ErpBillTypes.PUR_REQ, ErpBillTypes.PUR_INVOICE, ErpBillTypes.TRADE_FEE,
            ErpBillTypes.PUR_FEE_ALLOC, ErpBillTypes.STOCK_CHECK
    );

    static {
        ARAP_LABELS.put("AR_RECEIVABLE", "应收款/其他应收");
        ARAP_LABELS.put("AP_PAYABLE", "应付款/其他应付");
        ARAP_LABELS.put("AR_RECEIPT", "收款单");
        ARAP_LABELS.put("AP_PAYMENT", "付款单");
    }

    private final ErpReconcileMapper mapper;
    private final ErpBillMapper billMapper;
    private final CmCloudProperties properties;

    public ErpReconcileVO overview() {
        List<ErpReconcileRow> billRows = new ArrayList<>();
        long billTotal = 0;
        long billSynced = 0;
        long billLocal = 0;
        for (Map<String, Object> row : mapper.groupBills()) {
            ErpReconcileRow r = toRow("BILL", row);
            r.setTypeLabel(ErpBillTypes.labelOf(r.getTypeCode()));
            r.setSyncChannel(LOCAL_ONLY_BILLS.contains(r.getTypeCode()) ? "本地录入优先" : "API可同步");
            if (LOCAL_ONLY_BILLS.contains(r.getTypeCode())) {
                r.setNote("公开财贸 API 无此单据 ParamKey");
            }
            billRows.add(r);
            billTotal += r.getTotalCnt();
            billSynced += r.getSyncedCnt();
            billLocal += r.getLocalCnt();
        }
        // 补齐零数据的本地-only 类型，便于对账一眼看到缺口
        for (String type : LOCAL_ONLY_BILLS) {
            boolean exists = false;
            for (ErpReconcileRow r : billRows) {
                if (type.equals(r.getTypeCode())) {
                    exists = true;
                    break;
                }
            }
            if (!exists) {
                ErpReconcileRow empty = new ErpReconcileRow();
                empty.setCategory("BILL");
                empty.setTypeCode(type);
                empty.setTypeLabel(ErpBillTypes.labelOf(type));
                empty.setTotalCnt(0);
                empty.setSyncedCnt(0);
                empty.setLocalCnt(0);
                empty.setSyncChannel("本地录入优先");
                empty.setNote("公开财贸 API 无此单据 ParamKey");
                billRows.add(empty);
            }
        }

        List<ErpReconcileRow> arapRows = new ArrayList<>();
        long arapTotal = 0;
        long arapSynced = 0;
        for (Map<String, Object> row : mapper.groupArap()) {
            ErpReconcileRow r = toRow("ARAP", row);
            r.setTypeLabel(ARAP_LABELS.getOrDefault(r.getTypeCode(), r.getTypeCode()));
            r.setSyncChannel("API可同步");
            arapRows.add(r);
            arapTotal += r.getTotalCnt();
            arapSynced += r.getSyncedCnt();
        }

        List<String> notes = new ArrayList<>();
        notes.add("对账口径：有 source_bill_no 计为管家婆同步；无源单号计为本地录入。");
        notes.add("禁止反写管家婆；请购/开票/费用/盘点仅本地维护。");
        if (billSynced == 0 && billTotal == 0) {
            notes.add("当前无 ERP 单据，请先在「管家婆同步」执行「仅同步 ERP 单据」。");
        }

        return ErpReconcileVO.builder()
                .accountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME))
                .cloudOrgName(first(properties.getCloudOrgName(), ErpAccountDefaults.CLOUD_ORG_NAME))
                .billTotal(billTotal)
                .billSynced(billSynced)
                .billLocal(billLocal)
                .arapTotal(arapTotal)
                .arapSynced(arapSynced)
                .partnerTotal(mapper.countPartners())
                .productTotal(mapper.countProducts())
                .warehouseTotal(mapper.countWarehouses())
                .billRows(billRows)
                .arapRows(arapRows)
                .notes(notes)
                .build();
    }

    private ErpReconcileRow toRow(String category, Map<String, Object> map) {
        ErpReconcileRow r = new ErpReconcileRow();
        r.setCategory(category);
        r.setTypeCode(String.valueOf(mapGet(map, "typeCode", "typecode", "TYPECODE")));
        r.setTotalCnt(asLong(mapGet(map, "totalCnt", "totalcnt", "TOTALCNT")));
        r.setSyncedCnt(asLong(mapGet(map, "syncedCnt", "syncedcnt", "SYNCEDCNT")));
        r.setLocalCnt(asLong(mapGet(map, "localCnt", "localcnt", "LOCALCNT")));
        r.setLastUpdate(asDateTime(mapGet(map, "lastUpdate", "lastupdate", "LASTUPDATE")));
        return r;
    }

    private Object mapGet(Map<String, Object> map, String... keys) {
        if (map == null) {
            return null;
        }
        for (String key : keys) {
            if (map.containsKey(key)) {
                return map.get(key);
            }
        }
        for (Map.Entry<String, Object> e : map.entrySet()) {
            for (String key : keys) {
                if (e.getKey() != null && e.getKey().equalsIgnoreCase(key)) {
                    return e.getValue();
                }
            }
        }
        return null;
    }

    private long asLong(Object v) {
        if (v == null) {
            return 0L;
        }
        if (v instanceof Number) {
            return ((Number) v).longValue();
        }
        try {
            return Long.parseLong(String.valueOf(v));
        } catch (Exception e) {
            return 0L;
        }
    }

    private LocalDateTime asDateTime(Object v) {
        if (v == null) {
            return null;
        }
        if (v instanceof LocalDateTime) {
            return (LocalDateTime) v;
        }
        if (v instanceof Timestamp) {
            return ((Timestamp) v).toLocalDateTime();
        }
        try {
            return LocalDateTime.parse(String.valueOf(v).replace(' ', 'T'));
        } catch (Exception e) {
            return null;
        }
    }

    public List<Map<String, Object>> billDetails(String billType, Boolean syncedOnly, Boolean localOnly, Integer limit) {
        int lim = limit == null || limit <= 0 ? 500 : Math.min(limit, 5000);
        LambdaQueryWrapper<ErpBill> qw = new LambdaQueryWrapper<ErpBill>()
                .eq(StrUtil.isNotBlank(billType), ErpBill::getBillType, billType)
                .orderByDesc(ErpBill::getBillDate)
                .orderByDesc(ErpBill::getId);
        if (Boolean.TRUE.equals(syncedOnly)) {
            qw.isNotNull(ErpBill::getSourceBillNo).ne(ErpBill::getSourceBillNo, "");
        }
        if (Boolean.TRUE.equals(localOnly)) {
            qw.and(w -> w.isNull(ErpBill::getSourceBillNo).or().eq(ErpBill::getSourceBillNo, ""));
        }
        List<ErpBill> bills = billMapper.selectPage(new Page<>(1, lim), qw).getRecords();
        List<Map<String, Object>> result = new ArrayList<>();
        for (ErpBill bill : bills) {
            Map<String, Object> item = new LinkedHashMap<>();
            boolean synced = StringUtils.hasText(bill.getSourceBillNo());
            item.put("id", bill.getId());
            item.put("billType", bill.getBillType());
            item.put("billTypeLabel", ErpBillTypes.labelOf(bill.getBillType()));
            item.put("billNo", bill.getBillNo());
            item.put("sourceBillNo", bill.getSourceBillNo());
            item.put("billDate", bill.getBillDate());
            item.put("partnerName", bill.getPartnerName());
            item.put("warehouseName", bill.getWarehouseName());
            item.put("totalQty", bill.getTotalQty());
            item.put("totalAmount", bill.getTotalAmount());
            item.put("status", bill.getStatus());
            item.put("statusLabel", ErpBillStatus.label(bill.getStatus()));
            item.put("synced", synced);
            item.put("source", synced ? "管家婆同步" : "本地录入");
            result.add(item);
        }
        return result;
    }

    public String billDetailsCsv(String billType, Boolean syncedOnly, Boolean localOnly) {
        List<Map<String, Object>> rows = billDetails(billType, syncedOnly, localOnly, 5000);
        StringBuilder sb = new StringBuilder();
        sb.append('\ufeff');
        sb.append("单据类型,单据编码,本系统单号,源单号,日期,往来单位,仓库,数量,金额,状态,来源\n");
        for (Map<String, Object> row : rows) {
            sb.append(csv(row.get("billTypeLabel"))).append(',')
                    .append(csv(row.get("billType"))).append(',')
                    .append(csv(row.get("billNo"))).append(',')
                    .append(csv(row.get("sourceBillNo"))).append(',')
                    .append(csv(row.get("billDate"))).append(',')
                    .append(csv(row.get("partnerName"))).append(',')
                    .append(csv(row.get("warehouseName"))).append(',')
                    .append(csv(row.get("totalQty"))).append(',')
                    .append(csv(row.get("totalAmount"))).append(',')
                    .append(csv(row.get("statusLabel") != null ? row.get("statusLabel") : row.get("status"))).append(',')
                    .append(csv(row.get("source"))).append('\n');
        }
        return sb.toString();
    }

    private String csv(Object v) {
        if (v == null) {
            return "";
        }
        String s = String.valueOf(v).replace("\"", "\"\"");
        if (s.contains(",") || s.contains("\"") || s.contains("\n")) {
            return "\"" + s + "\"";
        }
        return s;
    }

    private String first(String value, String fallback) {
        return StringUtils.hasText(value) ? value : fallback;
    }
}
