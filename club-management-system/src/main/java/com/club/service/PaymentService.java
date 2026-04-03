package com.club.service;

import com.club.entity.Payment;
import com.club.vo.PaymentVO;
import java.util.List;

/**
 * 缴费Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
public interface PaymentService {

    /**
     * 创建缴费记录
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 是否成功
     */
    boolean createPayment(Integer userId, Integer activityId);

    /**
     * 完成支付
     * 
     * @param paymentId 缴费ID
     * @return 是否成功
     */
    boolean completePayment(Integer paymentId);

    /**
     * 获取缴费状态
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 缴费记录
     */
    Payment getPaymentStatus(Integer userId, Integer activityId);

    /**
     * 获取用户的所有缴费记录
     * 
     * @param userId 用户ID
     * @return 缴费记录列表
     */
    List<PaymentVO> getUserPayments(Integer userId);
}
