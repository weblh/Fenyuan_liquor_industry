package com.fenyuan.liquor.modules.erp.bill;

import com.fenyuan.liquor.modules.erp.arap.ErpArapBill;
import com.fenyuan.liquor.modules.erp.partner.ErpPartner;
import com.fenyuan.liquor.modules.erp.product.ErpProduct;
import com.fenyuan.liquor.modules.erp.stock.ErpStockLedger;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouse;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
public class ErpBillRelationVO {

    private ErpBillVO bill;
    private ErpPartner partner;
    private ErpWarehouse warehouse;
    private List<ErpProduct> products = new ArrayList<>();
    private ErpBill upstream;
    private List<ErpBill> downstream = new ArrayList<>();
    private List<ErpArapBill> arapBills = new ArrayList<>();
    private List<ErpStockLedger> stockLedgers = new ArrayList<>();
    private List<String> notes = new ArrayList<>();
}
