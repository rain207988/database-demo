package com.club.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.club.entity.Payment;
import com.club.entity.Activity;
import com.club.mapper.PaymentMapper;
import com.club.mapper.ActivityMapper;
import com.club.service.PaymentService;
import com.club.vo.PaymentVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.Resource;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 缴费Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Service
public class PaymentServiceImpl implements PaymentService {

    @Resource
    private PaymentMapper paymentMapper;

    @Resource
    private ActivityMapper activityMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean createPayment(Integer userId, Integer activityId) {
        // 检查活动是否存在
        Activity activity = activityMapper.selectById(activityId);
        if (activity == null) {
            throw new RuntimeException("活动不存在");
        }

        // 检查活动是否需要缴费
        if (activity.getFee() == null || activity.getFee().compareTo(BigDecimal.ZERO) <= 0) {
            throw new RuntimeException("该活动无需缴费");
        }

        // 检查是否已有缴费记录
        Payment existingPayment = paymentMapper.selectPaymentByUserAndActivity(userId, activityId);
        if (existingPayment != null) {
            throw new RuntimeException("缴费记录已存在");
        }

        // 创建缴费记录
        Payment payment = new Payment();
        payment.setUserId(userId);
        payment.setActivityId(activityId);
        payment.setAmount(activity.getFee());
        payment.setStatus("pending");

        return paymentMapper.insert(payment) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean completePayment(Integer paymentId) {
        Payment payment = paymentMapper.selectById(paymentId);
        if (payment == null) {
            throw new RuntimeException("缴费记录不存在");
        }

        if ("paid".equals(payment.getStatus())) {
            throw new RuntimeException("该缴费已完成");
        }

        payment.setStatus("paid");
        payment.setPaymentTime(LocalDateTime.now());
        return paymentMapper.updateById(payment) > 0;
    }

    @Override
    public Payment getPaymentStatus(Integer userId, Integer activityId) {
        return paymentMapper.selectPaymentByUserAndActivity(userId, activityId);
    }

    @Override
    public List<PaymentVO> getUserPayments(Integer userId) {
        return paymentMapper.selectUserPaymentsWithActivityInfo(userId);
    }
}
