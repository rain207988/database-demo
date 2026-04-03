package com.club.vo;

import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 缴费记录VO（包含活动信息）
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
public class PaymentVO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 缴费ID
     */
    private Integer paymentId;

    /**
     * 用户ID
     */
    private Integer userId;

    /**
     * 活动ID
     */
    private Integer activityId;

    /**
     * 活动标题
     */
    private String activityTitle;

    /**
     * 社团名称
     */
    private String clubName;

    /**
     * 金额
     */
    private BigDecimal amount;

    /**
     * 支付时间
     */
    private LocalDateTime paymentTime;

    /**
     * 状态: pending-待支付, paid-已支付, refunded-已退款
     */
    private String status;

    /**
     * 活动开始时间
     */
    private LocalDateTime activityStartTime;
}
