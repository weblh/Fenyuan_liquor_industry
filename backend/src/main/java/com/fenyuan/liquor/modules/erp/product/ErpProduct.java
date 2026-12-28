package com.fenyuan.liquor.modules.erp.product;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("erp_product")
public class ErpProduct {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String productCode;
    private String productName;
    private String spec;
    /** 基本单位 */
    private String unit;
    /** 辅助单位1（如件） */
    private String auxUnit1;
    /** 单位关系1：1 辅助单位1 = unitRate1 × 基本单位 */
    private java.math.BigDecimal unitRate1;
    private String series;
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
