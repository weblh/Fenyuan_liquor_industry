package com.fenyuan.liquor.modules.erp.common;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

public final class ErpBillTypes {

    public static final String PUR_REQ = "PUR_REQ";
    public static final String PUR_ORDER = "PUR_ORDER";
    public static final String PUR_EST_IN = "PUR_EST_IN";
    public static final String PUR_BILL = "PUR_BILL";
    public static final String PUR_RETURN = "PUR_RETURN";
    public static final String PUR_INVOICE = "PUR_INVOICE";
    public static final String TRADE_FEE = "TRADE_FEE";
    public static final String PUR_FEE_ALLOC = "PUR_FEE_ALLOC";
    public static final String SALE_ORDER = "SALE_ORDER";
    public static final String SALE_BILL = "SALE_BILL";
    public static final String SALE_RETURN = "SALE_RETURN";
    public static final String STOCK_IN = "STOCK_IN";
    public static final String STOCK_OUT = "STOCK_OUT";
    public static final String STOCK_CHECK = "STOCK_CHECK";
    public static final String STOCK_TRANSFER = "STOCK_TRANSFER";
    public static final String STOCK_GAIN = "STOCK_GAIN";
    public static final String STOCK_LOSS = "STOCK_LOSS";

    private static final Map<String, String> LABELS;

    static {
        Map<String, String> m = new LinkedHashMap<>();
        m.put(PUR_REQ, "请购单");
        m.put(PUR_ORDER, "采购订单");
        m.put(PUR_EST_IN, "估价入库单");
        m.put(PUR_BILL, "采购单");
        m.put(PUR_RETURN, "采购退货单");
        m.put(PUR_INVOICE, "采购开票");
        m.put(TRADE_FEE, "购销费用单");
        m.put(PUR_FEE_ALLOC, "采购费用分配单");
        m.put(SALE_ORDER, "销售订单");
        m.put(SALE_BILL, "销售单");
        m.put(SALE_RETURN, "销售退货单");
        m.put(STOCK_IN, "其它入库单");
        m.put(STOCK_OUT, "其它出库单");
        m.put(STOCK_CHECK, "盘点单");
        m.put(STOCK_TRANSFER, "调拨单");
        m.put(STOCK_GAIN, "报溢单");
        m.put(STOCK_LOSS, "报损单");
        LABELS = Collections.unmodifiableMap(m);
    }

    private ErpBillTypes() {
    }

    public static String labelOf(String type) {
        if (type == null) {
            return "";
        }
        String label = LABELS.get(type);
        return label != null ? label : type;
    }

    public static Map<String, String> allLabels() {
        return LABELS;
    }
}
