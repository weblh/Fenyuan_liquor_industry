package com.fenyuan.liquor.modules.erp.settle;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("erp_settle_method")
public class ErpSettleMethod {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String methodCode;
    private String methodName;
    private String mnemonic;
    private Integer status;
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
