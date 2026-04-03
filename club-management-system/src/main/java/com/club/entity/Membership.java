package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDate;

/**
 * 成员关系实体类
 * 对应数据库表: memberships
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("memberships")
public class Membership implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 成员关系ID
     */
    @TableId(value = "membership_id", type = IdType.AUTO)
    private Integer membershipId;

    /**
     * 用户ID
     */
    @TableField("user_id")
    private Integer userId;

    /**
     * 社团ID
     */
    @TableField("club_id")
    private Integer clubId;

    /**
     * 加入日期
     */
    @TableField(value = "join_date", fill = FieldFill.INSERT)
    private LocalDate joinDate;

    /**
     * 状态: pending-待审核, active-活跃, rejected-已拒绝, quit-已退出
     */
    @TableField("status")
    private String status;

    /**
     * 社团内角色: member-成员, president-社长, vice_president-副社长
     */
    @TableField("role")
    private String role;
}
