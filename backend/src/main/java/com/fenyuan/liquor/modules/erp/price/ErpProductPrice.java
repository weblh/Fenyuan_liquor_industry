package com.fenyuan.liquor.modules.erp.price;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("erp_product_price")
public class ErpProductPrice {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String productCode;
    private String productName;
    private String unit;
    private BigDecimal retailPrice;
    private BigDecimal minPrice;
    private BigDecimal wholesalePrice1;
    private BigDecimal wholesalePrice2;
    private BigDecimal wholesalePrice3;
    private BigDecimal wholesalePrice4;
    private BigDecimal wholesalePrice5;
    private BigDecimal lastPurchasePrice;
    private BigDecimal lastSalePrice;
    private BigDecimal refCost;
    private BigDecimal avgCost;
    private String sourceMark;
    private String accountSetName;
    @TableField(fill = FieldFill.INSERT)
    private Long createBy;
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Long updateBy;
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
    @TableLogic
    private Integer delFlag;
    private String remark;
}
