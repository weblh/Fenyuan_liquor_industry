package com.fenyuan.liquor.modules.erp.bill;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;

@Data
@TableName("erp_bill_line")
public class ErpBillLine {

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long billId;
    private Integer lineNo;
    private Long productId;
    private String productName;
    private String spec;
    private String unit;
    private BigDecimal qty;
    private BigDecimal price;
    private BigDecimal amount;
    private Long warehouseId;
    private String warehouseName;
    private String remark;
}
