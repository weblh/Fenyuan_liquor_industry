package com.fenyuan.liquor.modules.erp.reconcile;

import lombok.Builder;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
@Builder
public class ErpReconcileVO {
    private String accountSetName;
    private String cloudOrgName;
    private long billTotal;
    private long billSynced;
    private long billLocal;
    private long arapTotal;
    private long arapSynced;
    private long partnerTotal;
    private long productTotal;
    private long warehouseTotal;
    @Builder.Default
    private List<ErpReconcileRow> billRows = new ArrayList<>();
    @Builder.Default
    private List<ErpReconcileRow> arapRows = new ArrayList<>();
    @Builder.Default
    private List<String> notes = new ArrayList<>();
}
