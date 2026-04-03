package com.club.dto;

import lombok.Data;
import javax.validation.constraints.NotNull;
import java.io.Serializable;

/**
 * 缴费DTO
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
public class PaymentDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 缴费ID
     */
    private Integer paymentId;

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Integer userId;

    /**
     * 活动ID
     */
    @NotNull(message = "活动ID不能为空")
    private Integer activityId;
}
