package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 活动实体类
 * 对应数据库表: activities
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("activities")
public class Activity implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 活动ID
     */
    @TableId(value = "activity_id", type = IdType.AUTO)
    private Integer activityId;

    /**
     * 所属社团ID
     */
    @TableField("club_id")
    private Integer clubId;

    /**
     * 活动标题
     */
    @TableField("title")
    private String title;

    /**
     * 活动描述
     */
    @TableField("description")
    private String description;

    /**
     * 开始时间
     */
    @TableField("start_time")
    private LocalDateTime startTime;

    /**
     * 结束时间
     */
    @TableField("end_time")
    private LocalDateTime endTime;

    /**
     * 活动地点
     */
    @TableField("location")
    private String location;

    /**
     * 最大参与人数
     */
    @TableField("max_participants")
    private Integer maxParticipants;

    /**
     * 活动费用
     */
    @TableField("fee")
    private BigDecimal fee;

    /**
     * 状态: upcoming-即将开始, ongoing-进行中, finished-已结束, cancelled-已取消
     */
    @TableField("status")
    private String status;

    /**
     * 发布时间
     */
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
}
