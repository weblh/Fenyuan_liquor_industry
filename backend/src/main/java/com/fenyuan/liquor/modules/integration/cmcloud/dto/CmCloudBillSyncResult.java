package com.fenyuan.liquor.modules.integration.cmcloud.dto;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class CmCloudBillSyncResult {
    private String apiBaseUrl;
    private String beginDate;
    private String endDate;
    private int saleBills;
    private int inventoryUpdated;
    private int salesRank;
    private int onlineSale;
    private int productStructure;
    private int offsiteSale;
    private int customerMaintainUpdated;
    /** ERP 统一单据（采购/销售/库存/往来）写入条数 */
    private Integer erpBills;
    private String erpSyncMessage;
}
