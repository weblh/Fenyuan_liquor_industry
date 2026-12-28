package com.fenyuan.liquor.modules.erp.arap;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("erp_arap_bill")
public class ErpArapBill {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String billNo;
    private String arapType;
    private LocalDate billDate;
    private String bizPeriod;
    private Long partnerId;
    private String partnerName;
    private BigDecimal amount;
    private BigDecimal settledAmount;
    private BigDecimal balanceAmount;
    private String status;
    private String refBillType;
    private String refBillNo;
    private String accountSetName;
    private String sourceBillNo;
    private String sourceMark;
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
