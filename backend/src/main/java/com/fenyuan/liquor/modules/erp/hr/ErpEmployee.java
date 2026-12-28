package com.fenyuan.liquor.modules.erp.hr;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("erp_employee")
public class ErpEmployee {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String empCode;
    private String empName;
    private String deptName;
    private String titleName;
    private String phone;
    private String status;
    private LocalDate hireDate;
    private String accountSetName;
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
