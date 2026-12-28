package com.fenyuan.liquor.modules.erp.stock;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("erp_stock_ledger")
public class ErpStockLedger {

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long billId;
    private String billNo;
    private String billType;
    private Long billLineId;
    private LocalDate billDate;
    private Long partnerId;
    private String partnerName;
    private Long productId;
    private String productName;
    private Long warehouseId;
    private String warehouseName;
    private BigDecimal qtyDelta;
    private BigDecimal amountDelta;
    private String direction;
    private String status;
    private String accountSetName;
    private LocalDateTime createTime;
}
