package com.club.vo;

import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 活动详情VO（包含统计信息）
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
public class ActivityVO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 活动ID
     */
    private Integer activityId;

    /**
     * 社团ID
     */
    private Integer clubId;

    /**
     * 社团名称
     */
    private String clubName;

    /**
     * 活动标题
     */
    private String title;

    /**
     * 活动描述
     */
    private String description;

    /**
     * 开始时间
     */
    private LocalDateTime startTime;

    /**
     * 结束时间
     */
    private LocalDateTime endTime;

    /**
     * 活动地点
     */
    private String location;

    /**
     * 最大参与人数
     */
    private Integer maxParticipants;

    /**
     * 活动费用
     */
    private BigDecimal fee;

    /**
     * 状态
     */
    private String status;

    /**
     * 已报名人数
     */
    private Integer registrationCount;

    /**
     * 已签到人数
     */
    private Integer attendanceCount;

    /**
     * 是否已满员
     */
    private Boolean isFull;

    /**
     * 当前用户是否已报名
     */
    private Boolean isRegistered;

    /**
     * 当前用户是否已签到
     */
    private Boolean isAttended;
}
