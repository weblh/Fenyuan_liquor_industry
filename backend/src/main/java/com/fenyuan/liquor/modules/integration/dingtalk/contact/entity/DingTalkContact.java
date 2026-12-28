package com.fenyuan.liquor.modules.integration.dingtalk.contact.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("dingtalk_contact")
public class DingTalkContact {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String dingUserId;
    private String unionId;
    private String name;
    private String mobile;
    private String avatar;
    private String title;
    private Long deptId;
    private String deptName;

    /** 是否允许登录本系统：1 是 0 否 */
    private Integer loginAllowed;

    /** 是否超管：1 是 0 否 */
    private Integer isAdmin;

    /** 是否仍在通讯录：1 在职/在册 0 本次同步未再出现 */
    private Integer active;

    private LocalDateTime lastSyncTime;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    private String remark;
}
