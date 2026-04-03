package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 社团实体类
 * 对应数据库表: clubs
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("clubs")
public class Club implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 社团ID
     */
    @TableId(value = "club_id", type = IdType.AUTO)
    private Integer clubId;

    /**
     * 社团名称
     */
    @TableField("club_name")
    private String clubName;

    /**
     * 社团简介
     */
    @TableField("description")
    private String description;

    /**
     * 社长ID
     */
    @TableField("president_id")
    private Integer presidentId;

    /**
     * 成立日期
     */
    @TableField("founded_date")
    private LocalDate foundedDate;

    /**
     * 活动场地
     */
    @TableField("location")
    private String location;

    /**
     * 联系方式
     */
    @TableField("contact")
    private String contact;

    /**
     * 状态: pending-待审核, active-活跃, inactive-停用
     */
    @TableField("status")
    private String status;

    /**
     * 创建时间
     */
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
}
