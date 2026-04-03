package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 签到记录实体类
 * 对应数据库表: attendances
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("attendances")
public class Attendance implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 签到ID
     */
    @TableId(value = "attendance_id", type = IdType.AUTO)
    private Integer attendanceId;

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
     * 签到时间
     */
    @TableField(value = "check_in_time", fill = FieldFill.INSERT)
    private LocalDateTime checkInTime;
}
