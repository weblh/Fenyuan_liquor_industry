package com.fenyuan.liquor.modules.erp.stock;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("erp_stock_balance")
public class ErpStockBalance {

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long productId;
    private String productName;
    private Long warehouseId;
    private String warehouseName;
    private BigDecimal qty;
    private BigDecimal amount;
    private String accountSetName;
    private LocalDateTime updateTime;
}
