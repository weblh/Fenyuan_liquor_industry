package com.fenyuan.liquor.modules.integration.cmcloud.dto;

import lombok.Builder;
import lombok.Data;

import java.util.LinkedHashMap;
import java.util.Map;

@Data
@Builder
public class CmCloudErpBillSyncResult {
    private String apiBaseUrl;
    private String beginDate;
    private String endDate;
    private int saleOrder;
    private int saleBill;
    private int saleReturn;
    private int purOrder;
    private int purBill;
    private int purReturn;
    private int purEstIn;
    private int stockIn;
    private int stockOut;
    private int stockTransfer;
    private int stockGain;
    private int stockLoss;
    private int arReceipt;
    private int apPayment;
    private int arReceivable;
    private int apPayable;
    private int partnersUpserted;
    private int productsUpserted;
    private int warehousesUpserted;
    private int skipped;
    private String message;
    @Builder.Default
    private Map<String, String> warnings = new LinkedHashMap<>();

    public int totalBills() {
        return saleOrder + saleBill + saleReturn + purOrder + purBill + purReturn
                + purEstIn + stockIn + stockOut + stockTransfer + stockGain + stockLoss
                + arReceipt + apPayment + arReceivable + apPayable;
    }
}
