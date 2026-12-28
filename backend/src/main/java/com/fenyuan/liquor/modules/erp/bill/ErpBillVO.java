package com.fenyuan.liquor.modules.erp.bill;

import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.ArrayList;
import java.util.List;

@Data
@EqualsAndHashCode(callSuper = true)
public class ErpBillVO extends ErpBill {

    private List<ErpBillLine> lines = new ArrayList<>();
}
