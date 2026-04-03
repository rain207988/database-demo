package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 活动报名实体类
 * 对应数据库表: registrations
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("registrations")
public class Registration implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 报名ID
     */
    @TableId(value = "registration_id", type = IdType.AUTO)
    private Integer registrationId;

    /**
     * 用户ID
     */
    @TableField("user_id")
    private Integer userId;

    /**
     * 活动ID
     */
    @TableField("activity_id")
    private Integer activityId;

    /**
     * 报名时间
     */
    @TableField(value = "registration_time", fill = FieldFill.INSERT)
    private LocalDateTime registrationTime;

    /**
     * 状态: registered-已报名, cancelled-已取消, attended-已参加
     */
    @TableField("status")
    private String status;
}
