package com.fenyuan.liquor.modules.erp.bill;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("erp_bill")
public class ErpBill {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String billNo;
    private String billType;
    private LocalDate billDate;
    private String bizPeriod;
    private Long partnerId;
    private String partnerName;
    private Long warehouseId;
    private String warehouseName;
    /** 调拨入仓（仅 STOCK_TRANSFER） */
    private Long warehouseToId;
    private String warehouseToName;
    private BigDecimal totalQty;
    private BigDecimal totalAmount;
    private String status;
    private String operatorCode;
    /** 结算方式编码 */
    private String settleMethodCode;
    /** 结算方式名称 */
    private String settleMethodName;
    /** 部门（管家婆单据头） */
    private String deptName;
    private String accountSetName;

    private String cloudOrgName;
    private String sourceBillNo;
    private String sourceMark;
    private String refBillNo;
    /** 上游单据类型（下推链） */
    private String refBillType;
    /** 上游单据主键 */
    private Long refBillId;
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
    /** S8：金蝶凭证号衔接（本系统记录，不反写管家婆） */
    private String kingdeeVoucherNo;
}
