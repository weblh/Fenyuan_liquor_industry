package com.fenyuan.liquor.modules.integration.cmcloud.service;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.common.config.CmCloudProperties;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.modules.business.common.BizErpRules;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBill;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBillMapper;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBillService;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLine;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLineMapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBillMapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBillSyncFacade;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import com.fenyuan.liquor.modules.erp.partner.ErpPartner;
import com.fenyuan.liquor.modules.erp.partner.ErpPartnerMapper;
import com.fenyuan.liquor.modules.erp.product.ErpProduct;
import com.fenyuan.liquor.modules.erp.product.ErpProductMapper;
import com.fenyuan.liquor.modules.erp.remark.ErpCommonRemark;
import com.fenyuan.liquor.modules.erp.remark.ErpCommonRemarkMapper;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouse;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouseMapper;
import com.fenyuan.liquor.modules.integration.cmcloud.client.CmCloudApiClient;
import com.fenyuan.liquor.modules.integration.cmcloud.dto.CmCloudErpBillSyncResult;
import com.fenyuan.liquor.modules.integration.cmcloud.dto.CmCloudMasterSyncResult;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictData;
import com.fenyuan.liquor.modules.system.dict.entity.SysDictType;
import com.fenyuan.liquor.modules.system.dict.mapper.SysDictDataMapper;
import com.fenyuan.liquor.modules.system.dict.mapper.SysDictTypeMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * 财贸 API → erp_bill / erp_arap / 主数据（只读，禁止反写）。
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class CmCloudErpBillSyncService {

    private static final DateTimeFormatter MONTH_FMT = DateTimeFormatter.ofPattern("yyyy-MM");

    private final CmCloudProperties properties;
    private final CmCloudApiClient apiClient;
    private final ErpBillSyncFacade billSyncFacade;
    private final ErpArapBillMapper arapBillMapper;
    private final ErpArapBillService arapBillService;
    private final ErpPartnerMapper partnerMapper;
    private final ErpProductMapper productMapper;
    private final ErpWarehouseMapper warehouseMapper;
    private final ErpBillMapper billMapper;
    private final ErpBillLineMapper billLineMapper;
    private final ErpCommonRemarkMapper commonRemarkMapper;
    private final SysDictTypeMapper dictTypeMapper;
    private final SysDictDataMapper dictDataMapper;

    /**
     * 按类型只读同步 ERP 主档/字典（列表页「同步管家婆」）。
     * type: partner | product | warehouse | unit | remark | all
     */
    @Transactional(rollbackFor = Exception.class)
    public CmCloudMasterSyncResult syncErpMasters(String type) {
        if (!properties.isSyncEnabled()) {
            throw new BusinessException("管家婆同步已禁用");
        }
        if (properties.isWriteBackEnabled()) {
            throw new BusinessException("write-back-enabled=true 时拒绝同步；本系统仅允许只读拉取");
        }
        String t = StringUtils.hasText(type) ? type.trim().toLowerCase(Locale.ROOT) : "all";
        Map<String, String> warnings = new LinkedHashMap<>();
        Map<String, Integer> details = new LinkedHashMap<>();
        int total = 0;

        boolean needApi = "partner".equals(t) || "product".equals(t) || "warehouse".equals(t)
                || "unit".equals(t) || "all".equals(t);
        if (needApi) {
            apiClient.ping();
        }

        if ("partner".equals(t) || "all".equals(t)) {
            int n = syncMasterPartners(warnings);
            details.put("partner", n);
            total += n;
        }
        if ("product".equals(t) || "unit".equals(t) || "all".equals(t)) {
            Set<String> productNames = new LinkedHashSet<>();
            Set<String> units = new LinkedHashSet<>();
            int n = syncMasterProducts(productNames, units, warnings);
            if ("product".equals(t) || "all".equals(t)) {
                details.put("product", n);
                total += n;
            }
            if ("unit".equals(t) || "product".equals(t) || "all".equals(t)) {
                int u = upsertUnitsToDict(units, warnings);
                if ("unit".equals(t) || "all".equals(t)) {
                    u += upsertUnitsFromLocalProducts(warnings);
                }
                details.put("unit", u);
                total += u;
            }
        }
        if ("warehouse".equals(t) || "all".equals(t)) {
            int n = syncMasterWarehouses(warnings);
            details.put("warehouse", n);
            total += n;
        }
        if ("remark".equals(t) || "all".equals(t)) {
            // 财贸公开 API 无摘要 ParamKey：从已同步单据提取摘要词条
            warnings.putIfAbsent("常用/行摘要", "公开 API 无摘要主档接口；已从本地管家婆同步单据提取");
            int n = syncRemarksFromSyncedBills(warnings);
            details.put("remark", n);
            total += n;
        }
        if (details.isEmpty()) {
            throw new BusinessException("不支持的同步类型: " + type + "（可用 partner/product/warehouse/unit/remark/all）");
        }

        String msg = String.format("主档同步完成 type=%s，变更/新增 %d 条", t, total);
        return CmCloudMasterSyncResult.builder()
                .type(t)
                .count(total)
                .message(msg)
                .warnings(warnings)
                .details(details)
                .build();
    }

    @Transactional(rollbackFor = Exception.class)
    public CmCloudErpBillSyncResult syncErpBills() {
        if (!properties.isSyncEnabled()) {
            throw new BusinessException("管家婆同步已禁用");
        }
        if (properties.isWriteBackEnabled()) {
            throw new BusinessException("write-back-enabled=true 时拒绝同步；本系统仅允许只读拉取");
        }

        LocalDate end = LocalDate.now();
        LocalDate begin = end.minusDays(Math.max(properties.getBillSyncDays(), 1));
        String beginDate = begin.toString();
        String endDate = end.toString();

        apiClient.ping();

        Map<String, String> warnings = new LinkedHashMap<>();
        Set<String> partnerNames = new LinkedHashSet<>();
        Set<String> productNames = new LinkedHashSet<>();

        // 公开 API 未提供：请购/采购开票/购销费用/费用分配/盘点 → 仅本地录入
        warnings.put("请购/开票/费用/盘点", "财贸公开查询接口未提供 ParamKey，请在本系统本地录入");

        int saleOrder = pullTrade("DlyOrderData", 151, ErpBillTypes.SALE_ORDER, beginDate, endDate,
                partnerNames, productNames, warnings, "销售订单");
        int saleBill = pullTrade("DlySaleData", 11, ErpBillTypes.SALE_BILL, beginDate, endDate,
                partnerNames, productNames, warnings, "销售单");
        int saleReturn = pullTrade("DlySaleData", 45, ErpBillTypes.SALE_RETURN, beginDate, endDate,
                partnerNames, productNames, warnings, "销售退货单");

        int purOrder = pullTrade("DlyOrderData", 150, ErpBillTypes.PUR_ORDER, beginDate, endDate,
                partnerNames, productNames, warnings, "采购订单");
        int purBill = pullTrade("DlyBuyData", 34, ErpBillTypes.PUR_BILL, beginDate, endDate,
                partnerNames, productNames, warnings, "采购单");
        int purReturn = pullTrade("DlyBuyData", 6, ErpBillTypes.PUR_RETURN, beginDate, endDate,
                partnerNames, productNames, warnings, "采购退货单");
        int purEstIn = pullTrade("DlyBuyData", 161, ErpBillTypes.PUR_EST_IN, beginDate, endDate,
                partnerNames, productNames, warnings, "估价入库单");

        int stockIn = pullTrade("DlyOtherData", 140, ErpBillTypes.STOCK_IN, beginDate, endDate,
                partnerNames, productNames, warnings, "其它入库单");
        int stockOut = pullTrade("DlyOtherData", 141, ErpBillTypes.STOCK_OUT, beginDate, endDate,
                partnerNames, productNames, warnings, "其它出库单");
        int stockTransfer = pullTrade("DlyOtherData", 21, ErpBillTypes.STOCK_TRANSFER, beginDate, endDate,
                partnerNames, productNames, warnings, "调拨单");
        int stockGain = pullTrade("DlyOtherData", 14, ErpBillTypes.STOCK_GAIN, beginDate, endDate,
                partnerNames, productNames, warnings, "报溢单");
        int stockLoss = pullTrade("DlyOtherData", 9, ErpBillTypes.STOCK_LOSS, beginDate, endDate,
                partnerNames, productNames, warnings, "报损单");

        int arReceipt = pullArap("DlyGatheringData", 4, "AR_RECEIPT", beginDate, endDate,
                partnerNames, warnings, "收款单");
        int apPayment = pullArap("DlyPaymentData", 66, "AP_PAYMENT", beginDate, endDate,
                partnerNames, warnings, "付款单");
        int arReceivable = pullArap("DlyOtherGatheringData", 2, "AR_RECEIVABLE", beginDate, endDate,
                partnerNames, warnings, "其他应收单");
        int apPayable = pullArap("DlyOtherPaymentData", 3, "AP_PAYABLE", beginDate, endDate,
                partnerNames, warnings, "其他应付单");

        int masterPartners = syncMasterPartners(warnings);
        Set<String> unitNames = new LinkedHashSet<>();
        int masterProducts = syncMasterProducts(productNames, unitNames, warnings);
        upsertUnitsToDict(unitNames, warnings);
        int warehouses = syncMasterWarehouses(warnings);
        int partners = masterPartners + upsertPartners(partnerNames);
        int products = masterProducts + upsertProducts(productNames);

        int bizTotal = saleOrder + saleBill + saleReturn + purOrder + purBill + purReturn
                + purEstIn + stockIn + stockOut + stockTransfer + stockGain + stockLoss;
        int arapTotal = arReceipt + apPayment + arReceivable + apPayable;
        String msg = String.format("ERP同步完成：业务单据=%d，往来=%d，客商=%d，存货=%d，仓库=%d",
                bizTotal, arapTotal, partners, products, warehouses);

        return CmCloudErpBillSyncResult.builder()
                .apiBaseUrl(properties.getApiBaseUrl())
                .beginDate(beginDate)
                .endDate(endDate)
                .saleOrder(saleOrder)
                .saleBill(saleBill)
                .saleReturn(saleReturn)
                .purOrder(purOrder)
                .purBill(purBill)
                .purReturn(purReturn)
                .purEstIn(purEstIn)
                .stockIn(stockIn)
                .stockOut(stockOut)
                .stockTransfer(stockTransfer)
                .stockGain(stockGain)
                .stockLoss(stockLoss)
                .arReceipt(arReceipt)
                .apPayment(apPayment)
                .arReceivable(arReceivable)
                .apPayable(apPayable)
                .partnersUpserted(partners)
                .productsUpserted(products)
                .warehousesUpserted(warehouses)
                .skipped(0)
                .message(msg)
                .warnings(warnings)
                .build();
    }

    private int pullTrade(String paramKey, int vchType, String billType,
                          String beginDate, String endDate,
                          Set<String> partnerNames, Set<String> productNames,
                          Map<String, String> warnings, String label) {
        JSONArray bills;
        try {
            bills = apiClient.fetchAll(paramKey, param -> {
                param.put("VchType", vchType);
                param.put("BeginDate", beginDate);
                param.put("EndDate", endDate);
            });
        } catch (Exception e) {
            warnings.put(label, e.getMessage());
            log.warn("拉取{}失败: {}", label, e.getMessage());
            return 0;
        }

        int count = 0;
        for (int i = 0; i < bills.size(); i++) {
            JSONObject bill = bills.getJSONObject(i);
            String sourceNo = firstNonBlank(text(bill, "number"), text(bill, "Number"),
                    text(bill, "vchnumber"), String.valueOf(bill.get("vchcode")));
            if (!StringUtils.hasText(sourceNo) || "null".equalsIgnoreCase(sourceNo)) {
                continue;
            }
            String partner = firstNonBlank(text(bill, "bfullname"), text(bill, "BFullName"),
                    text(bill, "bfullname"));
            if (StringUtils.hasText(partner)) {
                partnerNames.add(partner);
            }
            LocalDate billDate = parseDate(firstNonBlank(text(bill, "date"), text(bill, "Date")));
            BigDecimal totalAmount = firstDecimal(bill, "billtotal", "BillTotal", "total", "Total",
                    "discounttotal", "tax_total");
            String headerWarehouse = firstNonBlank(text(bill, "kfullname"), text(bill, "KFullName"));

            List<ErpBillLine> lines = new ArrayList<>();
            BigDecimal totalQty = BigDecimal.ZERO;
            JSONArray details = bill.getJSONArray("detail");
            if (details != null) {
                for (int d = 0; d < details.size(); d++) {
                    JSONObject row = details.getJSONObject(d);
                    String productName = firstNonBlank(text(row, "pfullname"), text(row, "PFullName"),
                            text(row, "pname"));
                    if (!StringUtils.hasText(productName)) {
                        continue;
                    }
                    productNames.add(productName);
                    BigDecimal qty = firstDecimal(row, "qty", "Qty");
                    if (qty == null) {
                        qty = BigDecimal.ZERO;
                    }
                    BigDecimal price = firstDecimal(row, "price", "Price", "discountprice");
                    BigDecimal amount = firstDecimal(row, "total", "Total", "discounttotal", "tax_total");
                    if (amount == null && price != null) {
                        amount = qty.multiply(price);
                    }
                    ErpBillLine line = new ErpBillLine();
                    line.setLineNo(d + 1);
                    line.setProductName(productName);
                    line.setSpec(firstNonBlank(text(row, "pstandard"), text(row, "PStandard"), text(row, "standard")));
                    line.setUnit(firstNonBlank(text(row, "unitname"), text(row, "UnitName"), "件"));
                    line.setQty(qty);
                    line.setPrice(price != null ? price : BigDecimal.ZERO);
                    line.setAmount(amount != null ? amount : BigDecimal.ZERO);
                    line.setWarehouseName(firstNonBlank(text(row, "kfullname"), text(row, "KFullName"), headerWarehouse));
                    line.setRemark(text(row, "comment"));
                    lines.add(line);
                    totalQty = totalQty.add(qty);
                }
            }
            if (totalAmount == null) {
                totalAmount = lines.stream()
                        .map(ErpBillLine::getAmount)
                        .filter(a -> a != null)
                        .reduce(BigDecimal.ZERO, BigDecimal::add);
            }
            String warehouse = StringUtils.hasText(headerWarehouse)
                    ? headerWarehouse
                    : lines.stream().map(ErpBillLine::getWarehouseName)
                    .filter(StringUtils::hasText).findFirst().orElse(null);

            billSyncFacade.upsertFromSource(billType, sourceNo, billDate, partner, warehouse,
                    totalQty, totalAmount, lines);
            count++;
        }
        return count;
    }

    private int pullArap(String paramKey, int vchType, String arapType,
                         String beginDate, String endDate,
                         Set<String> partnerNames, Map<String, String> warnings, String label) {
        JSONArray bills;
        try {
            bills = apiClient.fetchAll(paramKey, param -> {
                param.put("VchType", vchType);
                param.put("BeginDate", beginDate);
                param.put("EndDate", endDate);
            });
        } catch (Exception e) {
            warnings.put(label, e.getMessage());
            log.warn("拉取{}失败: {}", label, e.getMessage());
            return 0;
        }

        int count = 0;
        for (int i = 0; i < bills.size(); i++) {
            JSONObject bill = bills.getJSONObject(i);
            String sourceNo = firstNonBlank(text(bill, "number"), text(bill, "Number"),
                    String.valueOf(bill.get("vchcode")));
            if (!StringUtils.hasText(sourceNo) || "null".equalsIgnoreCase(sourceNo)) {
                continue;
            }
            String partner = firstNonBlank(text(bill, "bfullname"), text(bill, "BFullName"));
            if (StringUtils.hasText(partner)) {
                partnerNames.add(partner);
            }
            LocalDate billDate = parseDate(firstNonBlank(text(bill, "date"), text(bill, "Date")));
            BigDecimal amount = firstDecimal(bill, "total", "Total", "billtotal", "BillTotal");
            if (amount == null) {
                amount = BigDecimal.ZERO;
            }
            BigDecimal settled = firstDecimal(bill, "settletotal", "SettleTotal");
            if (settled == null) {
                settled = amount;
            }
            upsertArap(arapType, sourceNo, billDate, partner, amount, settled,
                    firstNonBlank(text(bill, "sourcevchnumber"), text(bill, "SourceVchNumber")));
            count++;
        }
        return count;
    }

    private void upsertArap(String arapType, String sourceNo, LocalDate billDate, String partner,
                            BigDecimal amount, BigDecimal settled, String refBillNo) {
        ErpArapBill exists = arapBillMapper.selectOne(new LambdaQueryWrapper<ErpArapBill>()
                .eq(ErpArapBill::getArapType, arapType)
                .eq(ErpArapBill::getSourceBillNo, sourceNo)
                .last("LIMIT 1"));
        ErpArapBill row = exists != null ? exists : new ErpArapBill();
        row.setArapType(arapType);
        row.setSourceBillNo(sourceNo);
        row.setSourceMark(BizErpRules.ERP_BILL_SYNC_MARK + sourceNo + "]");
        row.setBillNo(arapType + "-" + sourceNo);
        row.setBillDate(billDate != null ? billDate : LocalDate.now());
        row.setBizPeriod(row.getBillDate().format(MONTH_FMT));
        row.setPartnerName(partner);
        row.setAmount(amount);
        row.setSettledAmount(settled);
        row.setBalanceAmount(amount.subtract(settled));
        row.setStatus(row.getBalanceAmount().compareTo(BigDecimal.ZERO) == 0 ? "CLEARED" : "OPEN");
        row.setRefBillNo(refBillNo);
        row.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
        boolean first = exists == null;
        if (first) {
            arapBillMapper.insert(row);
        } else {
            arapBillMapper.updateById(row);
        }
        // 首次同步的收/付款：按勾稽单号核销应收/应付（避免重同步重复加已结）
        if (first && ("AR_RECEIPT".equals(arapType) || "AP_PAYMENT".equals(arapType))) {
            arapBillService.settleLinkedAfterSync(row);
        }
    }

    private int syncMasterPartners(Map<String, String> warnings) {
        int n = 0;
        n += pullPartnerBase("customer", "CUSTOMER", warnings, "客户主档");
        n += pullPartnerBase("supplier", "SUPPLIER", warnings, "供应商主档");
        return n;
    }

    private int pullPartnerBase(String paramKey, String partnerType,
                                Map<String, String> warnings, String label) {
        JSONArray rows;
        try {
            rows = apiClient.fetchAll(paramKey, param -> {
            });
        } catch (Exception e) {
            warnings.put(label, e.getMessage());
            return 0;
        }
        int n = 0;
        for (int i = 0; i < rows.size(); i++) {
            JSONObject row = rows.getJSONObject(i);
            String name = firstNonBlank(text(row, "fullname"), text(row, "FullName"), text(row, "name"),
                    text(row, "BFullName"), text(row, "bfullname"));
            if (!StringUtils.hasText(name)) {
                continue;
            }
            String code = firstNonBlank(text(row, "usercode"), text(row, "UserCode"), text(row, "code"));
            ErpPartner exists = partnerMapper.selectOne(new LambdaQueryWrapper<ErpPartner>()
                    .eq(ErpPartner::getPartnerName, name)
                    .last("LIMIT 1"));
            if (exists != null) {
                boolean changed = false;
                if (!partnerType.equals(exists.getPartnerType())
                        && !"BOTH".equals(exists.getPartnerType())) {
                    if ("CUSTOMER".equals(exists.getPartnerType()) && "SUPPLIER".equals(partnerType)
                            || "SUPPLIER".equals(exists.getPartnerType()) && "CUSTOMER".equals(partnerType)) {
                        exists.setPartnerType("BOTH");
                        changed = true;
                    }
                }
                if (StringUtils.hasText(code) && !StringUtils.hasText(exists.getPartnerCode())) {
                    exists.setPartnerCode(code);
                    changed = true;
                }
                if (changed) {
                    partnerMapper.updateById(exists);
                    n++;
                }
                continue;
            }
            ErpPartner p = new ErpPartner();
            p.setPartnerName(name);
            p.setPartnerCode(code);
            p.setPartnerType(partnerType);
            p.setPhone(firstNonBlank(text(row, "mobile"), text(row, "tel"), text(row, "phone")));
            p.setAddress(firstNonBlank(text(row, "address"), text(row, "Address")));
            p.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
            p.setSourceMark(BizErpRules.ERP_SYNC_MARK + "MASTER:" + partnerType + "]");
            p.setRemark("CMCloud 主档同步");
            partnerMapper.insert(p);
            n++;
        }
        return n;
    }

    private int syncMasterProducts(Set<String> productNames, Set<String> units, Map<String, String> warnings) {
        JSONArray rows;
        try {
            rows = apiClient.fetchAll("ptype", param -> {
            });
        } catch (Exception e) {
            warnings.put("存货主档", e.getMessage());
            return 0;
        }
        int n = 0;
        for (int i = 0; i < rows.size(); i++) {
            JSONObject row = rows.getJSONObject(i);
            String name = firstNonBlank(text(row, "fullname"), text(row, "FullName"), text(row, "PFullName"),
                    text(row, "pname"), text(row, "name"));
            if (!StringUtils.hasText(name)) {
                continue;
            }
            if (productNames != null) {
                productNames.add(name);
            }
            String code = firstNonBlank(text(row, "usercode"), text(row, "UserCode"), text(row, "code"));
            String spec = firstNonBlank(text(row, "standard"), text(row, "Standard"), text(row, "pstandard"));
            String unit = firstNonBlank(text(row, "unitname"), text(row, "UnitName"), "件");
            if (units != null && StringUtils.hasText(unit)) {
                units.add(unit);
            }
            ErpProduct exists = productMapper.selectOne(new LambdaQueryWrapper<ErpProduct>()
                    .eq(ErpProduct::getProductName, name)
                    .last("LIMIT 1"));
            if (exists != null) {
                boolean changed = false;
                if (StringUtils.hasText(code) && !code.equals(exists.getProductCode())) {
                    exists.setProductCode(code);
                    changed = true;
                }
                if (StringUtils.hasText(spec) && !spec.equals(exists.getSpec())) {
                    exists.setSpec(spec);
                    changed = true;
                }
                if (StringUtils.hasText(unit) && !unit.equals(exists.getUnit())) {
                    exists.setUnit(unit);
                    changed = true;
                }
                if (changed) {
                    productMapper.updateById(exists);
                    n++;
                }
                continue;
            }
            ErpProduct p = new ErpProduct();
            p.setProductName(name);
            p.setProductCode(code);
            p.setSpec(StringUtils.hasText(spec) ? spec : BizErpRules.specOf(name));
            p.setUnit(unit);
            p.setSeries(BizErpRules.seriesOf(name));
            p.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
            p.setSourceMark(BizErpRules.ERP_SYNC_MARK + "MASTER:PRODUCT]");
            p.setRemark("CMCloud 存货主档同步");
            productMapper.insert(p);
            n++;
        }
        return n;
    }

    private int upsertUnitsToDict(Set<String> units, Map<String, String> warnings) {
        if (units == null || units.isEmpty()) {
            return 0;
        }
        SysDictType type = ensureUnitDictType(warnings);
        if (type == null) {
            return 0;
        }
        int n = 0;
        Long sortCount = dictDataMapper.selectCount(new LambdaQueryWrapper<SysDictData>()
                .eq(SysDictData::getDictTypeId, type.getId()));
        int sort = sortCount == null ? 0 : sortCount.intValue();
        for (String unit : units) {
            if (!StringUtils.hasText(unit)) {
                continue;
            }
            Long cnt = dictDataMapper.selectCount(new LambdaQueryWrapper<SysDictData>()
                    .eq(SysDictData::getDictTypeId, type.getId())
                    .eq(SysDictData::getValue, unit));
            if (cnt != null && cnt > 0) {
                continue;
            }
            SysDictData d = new SysDictData();
            d.setDictTypeId(type.getId());
            d.setLabel(unit);
            d.setValue(unit);
            d.setSort(++sort);
            d.setStatus(1);
            d.setIsDefault("件".equals(unit) ? 1 : 0);
            d.setRemark("CMCloud 存货单位同步");
            dictDataMapper.insert(d);
            n++;
        }
        return n;
    }

    private int upsertUnitsFromLocalProducts(Map<String, String> warnings) {
        List<ErpProduct> products = productMapper.selectList(new LambdaQueryWrapper<ErpProduct>()
                .select(ErpProduct::getUnit)
                .isNotNull(ErpProduct::getUnit));
        Set<String> units = new LinkedHashSet<>();
        for (ErpProduct p : products) {
            if (StringUtils.hasText(p.getUnit())) {
                units.add(p.getUnit().trim());
            }
        }
        return upsertUnitsToDict(units, warnings);
    }

    private SysDictType ensureUnitDictType(Map<String, String> warnings) {
        SysDictType type = dictTypeMapper.selectOne(new LambdaQueryWrapper<SysDictType>()
                .eq(SysDictType::getCode, "erp_unit")
                .last("LIMIT 1"));
        if (type != null) {
            return type;
        }
        try {
            SysDictType neo = new SysDictType();
            neo.setName("计量单位");
            neo.setCode("erp_unit");
            neo.setStatus(1);
            neo.setRemark("存货/单据行单位（管家婆同步）");
            dictTypeMapper.insert(neo);
            return neo;
        } catch (Exception e) {
            warnings.put("计量单位字典", e.getMessage());
            return null;
        }
    }

    private int syncRemarksFromSyncedBills(Map<String, String> warnings) {
        int n = 0;
        try {
            List<ErpBill> bills = billMapper.selectList(new LambdaQueryWrapper<ErpBill>()
                    .likeRight(ErpBill::getSourceMark, BizErpRules.ERP_SYNC_MARK)
                    .isNotNull(ErpBill::getRemark)
                    .ne(ErpBill::getRemark, ""));
            for (ErpBill bill : bills) {
                n += upsertRemark(bill.getRemark().trim(), "常用批示语", "H");
            }
            List<ErpBill> gjpBills = billMapper.selectList(new LambdaQueryWrapper<ErpBill>()
                    .likeRight(ErpBill::getSourceMark, BizErpRules.ERP_SYNC_MARK)
                    .select(ErpBill::getId));
            if (!gjpBills.isEmpty()) {
                List<Long> ids = new ArrayList<>();
                for (ErpBill b : gjpBills) {
                    ids.add(b.getId());
                }
                // 分批避免 IN 过长
                for (int i = 0; i < ids.size(); i += 500) {
                    List<Long> slice = ids.subList(i, Math.min(i + 500, ids.size()));
                    List<ErpBillLine> lines = billLineMapper.selectList(new LambdaQueryWrapper<ErpBillLine>()
                            .in(ErpBillLine::getBillId, slice)
                            .isNotNull(ErpBillLine::getRemark)
                            .ne(ErpBillLine::getRemark, ""));
                    for (ErpBillLine line : lines) {
                        n += upsertRemark(line.getRemark().trim(), "行摘要", "L");
                    }
                }
            }
        } catch (Exception e) {
            warnings.put("摘要提取", e.getMessage());
        }
        return n;
    }

    private int upsertRemark(String content, String category, String codePrefix) {
        if (!StringUtils.hasText(content) || content.length() > 200) {
            return 0;
        }
        Long cnt = commonRemarkMapper.selectCount(new LambdaQueryWrapper<ErpCommonRemark>()
                .eq(ErpCommonRemark::getContent, content)
                .eq(ErpCommonRemark::getCategory, category));
        if (cnt != null && cnt > 0) {
            return 0;
        }
        ErpCommonRemark row = new ErpCommonRemark();
        row.setContent(content);
        row.setCategory(category);
        row.setRemarkCode(codePrefix + Math.abs(content.hashCode() % 100000));
        row.setQueryCode(content.length() <= 8 ? content : content.substring(0, 8));
        row.setSort(0);
        row.setStatus(1);
        row.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
        row.setRemark("从管家婆同步单据提取");
        commonRemarkMapper.insert(row);
        return 1;
    }

    private int syncMasterWarehouses(Map<String, String> warnings) {
        JSONArray rows;
        try {
            rows = apiClient.fetchAll("stock", param -> {
            });
        } catch (Exception e) {
            warnings.put("仓库主档", e.getMessage());
            return 0;
        }
        int n = 0;
        for (int i = 0; i < rows.size(); i++) {
            JSONObject row = rows.getJSONObject(i);
            String name = firstNonBlank(text(row, "fullname"), text(row, "FullName"), text(row, "KFullName"),
                    text(row, "name"), text(row, "kfullname"));
            if (!StringUtils.hasText(name)) {
                continue;
            }
            String code = firstNonBlank(text(row, "usercode"), text(row, "UserCode"), text(row, "code"));
            ErpWarehouse exists = warehouseMapper.selectOne(new LambdaQueryWrapper<ErpWarehouse>()
                    .eq(ErpWarehouse::getWarehouseName, name)
                    .last("LIMIT 1"));
            if (exists != null) {
                if (StringUtils.hasText(code) && !StringUtils.hasText(exists.getWarehouseCode())) {
                    exists.setWarehouseCode(code);
                    warehouseMapper.updateById(exists);
                    n++;
                }
                continue;
            }
            ErpWarehouse w = new ErpWarehouse();
            w.setWarehouseName(name);
            w.setWarehouseCode(code);
            w.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
            w.setSourceMark(BizErpRules.ERP_SYNC_MARK + "MASTER:WH]");
            w.setRemark("CMCloud 仓库主档同步");
            warehouseMapper.insert(w);
            n++;
        }
        return n;
    }

    private int upsertPartners(Set<String> names) {
        int n = 0;
        for (String name : names) {
            if (!StringUtils.hasText(name)) {
                continue;
            }
            ErpPartner exists = partnerMapper.selectOne(new LambdaQueryWrapper<ErpPartner>()
                    .eq(ErpPartner::getPartnerName, name)
                    .last("LIMIT 1"));
            if (exists != null) {
                continue;
            }
            ErpPartner p = new ErpPartner();
            p.setPartnerName(name);
            p.setPartnerType("BOTH");
            p.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
            p.setSourceMark(BizErpRules.ERP_SYNC_MARK + "PARTNER]");
            p.setRemark("CMCloud 单据同步自动建档");
            partnerMapper.insert(p);
            n++;
        }
        return n;
    }

    private int upsertProducts(Set<String> names) {
        int n = 0;
        for (String name : names) {
            if (!StringUtils.hasText(name)) {
                continue;
            }
            ErpProduct exists = productMapper.selectOne(new LambdaQueryWrapper<ErpProduct>()
                    .eq(ErpProduct::getProductName, name)
                    .last("LIMIT 1"));
            if (exists != null) {
                continue;
            }
            ErpProduct p = new ErpProduct();
            p.setProductName(name);
            p.setUnit("件");
            p.setSeries(BizErpRules.seriesOf(name));
            p.setSpec(BizErpRules.specOf(name));
            p.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
            p.setSourceMark(BizErpRules.ERP_SYNC_MARK + "PRODUCT]");
            p.setRemark("CMCloud 单据同步自动建档");
            productMapper.insert(p);
            n++;
        }
        return n;
    }

    private LocalDate parseDate(String s) {
        if (!StringUtils.hasText(s)) {
            return null;
        }
        try {
            return LocalDate.parse(s.length() >= 10 ? s.substring(0, 10) : s);
        } catch (Exception e) {
            return null;
        }
    }

    private String text(JSONObject obj, String key) {
        if (obj == null || !obj.containsKey(key)) {
            return "";
        }
        Object v = obj.get(key);
        return v == null ? "" : String.valueOf(v).trim();
    }

    private BigDecimal firstDecimal(JSONObject obj, String... keys) {
        for (String key : keys) {
            if (obj == null || !obj.containsKey(key)) {
                continue;
            }
            Object v = obj.get(key);
            if (v == null || !StringUtils.hasText(String.valueOf(v))) {
                continue;
            }
            try {
                return new BigDecimal(String.valueOf(v));
            } catch (Exception ignored) {
                // next
            }
        }
        return null;
    }

    private String firstNonBlank(String... values) {
        for (String v : values) {
            if (StringUtils.hasText(v) && !"null".equalsIgnoreCase(v)) {
                return v;
            }
        }
        return "";
    }

    private String first(String value, String fallback) {
        return StringUtils.hasText(value) ? value : fallback;
    }
}
