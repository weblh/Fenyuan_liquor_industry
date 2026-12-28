package com.fenyuan.liquor.modules.erp.partner;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("erp_partner")
public class ErpPartner {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String partnerCode;
    private String partnerName;
    private String partnerType;
    private String contactName;
    private String phone;
    private String address;
    private String province;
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
