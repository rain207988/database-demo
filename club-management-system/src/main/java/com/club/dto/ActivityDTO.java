package com.club.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 活动创建/更新DTO
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ActivityDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 活动ID（更新时需要）
     */
    private Integer activityId;

    /**
     * 所属社团ID
     */
    @NotNull(message = "社团ID不能为空")
    private Integer clubId;

    /**
     * 活动标题
     */
    @NotBlank(message = "活动标题不能为空")
    private String title;

    /**
     * 活动描述
     */
    private String description;

    /**
     * 开始时间
     */
    @NotNull(message = "开始时间不能为空")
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
}
