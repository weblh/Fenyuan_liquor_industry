package com.fenyuan.liquor.modules.erp.remark;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("erp_common_remark")
public class ErpCommonRemark {

    @TableId(type = IdType.AUTO)
    private Long id;
    private String remarkCode;
    private String content;
    private String queryCode;
    private String category;
    private Integer sort;
    private Integer status;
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
