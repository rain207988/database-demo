package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 缴费记录实体类
 * 对应数据库表: payments
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@TableName("payments")
public class Payment implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 缴费ID
     */
    @TableId(value = "payment_id", type = IdType.AUTO)
    private Integer paymentId;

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
     * 金额
     */
    @TableField("amount")
    private BigDecimal amount;

    /**
     * 支付时间
     */
    @TableField("payment_time")
    private LocalDateTime paymentTime;

    /**
     * 状态: pending-待支付, paid-已支付, refunded-已退款
     */
    @TableField("status")
    private String status;
}
