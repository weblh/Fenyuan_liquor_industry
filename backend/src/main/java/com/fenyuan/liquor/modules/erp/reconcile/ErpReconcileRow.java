package com.fenyuan.liquor.modules.erp.reconcile;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ErpReconcileRow {
    private String category;
    private String typeCode;
    private String typeLabel;
    private long totalCnt;
    private long syncedCnt;
    private long localCnt;
    private LocalDateTime lastUpdate;
    private String syncChannel;
    private String note;
}
