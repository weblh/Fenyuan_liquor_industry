package com.fenyuan.liquor.modules.erp.common;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 对齐管家婆：凡进销存单据引起数量变动的，过账必须驱动库存。
 * 订单/请购/开票/费用类不改库存。
 * 调拨、盘点在 {@link com.fenyuan.liquor.modules.erp.stock.ErpStockPostingService} 特殊处理。
 */
public final class ErpStockRules {

    /**
     * 简单符号表（不含调拨双仓、盘点实盘差）。
     * 1=入库，-1=出库。
     */
    public static final Map<String, Integer> QTY_SIGN;

    static {
        Map<String, Integer> m = new LinkedHashMap<>();
        m.put(ErpBillTypes.PUR_BILL, 1);
        m.put(ErpBillTypes.PUR_EST_IN, 1);
        m.put(ErpBillTypes.PUR_RETURN, -1);
        m.put(ErpBillTypes.SALE_BILL, -1);
        m.put(ErpBillTypes.SALE_RETURN, 1);
        m.put(ErpBillTypes.STOCK_IN, 1);
        m.put(ErpBillTypes.STOCK_GAIN, 1);
        m.put(ErpBillTypes.STOCK_OUT, -1);
        m.put(ErpBillTypes.STOCK_LOSS, -1);
        // 调拨/盘点：affectsStock=true，符号由 posting 专用逻辑计算
        m.put(ErpBillTypes.STOCK_TRANSFER, 0);
        m.put(ErpBillTypes.STOCK_CHECK, 0);
        QTY_SIGN = Collections.unmodifiableMap(m);
    }

    private ErpStockRules() {
    }

    public static boolean affectsStock(String billType) {
        return billType != null && QTY_SIGN.containsKey(billType);
    }

    public static boolean isTransfer(String billType) {
        return ErpBillTypes.STOCK_TRANSFER.equals(billType);
    }

    public static boolean isCheck(String billType) {
        return ErpBillTypes.STOCK_CHECK.equals(billType);
    }

    /** @return 1 入库，-1 出库，0 特殊/不影响简单符号 */
    public static int qtySign(String billType) {
        Integer s = QTY_SIGN.get(billType);
        return s == null ? 0 : s;
    }

    public static boolean isInbound(String billType) {
        return qtySign(billType) > 0;
    }
}
