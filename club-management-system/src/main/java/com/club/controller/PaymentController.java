package com.club.controller;

import com.club.common.Result;
import com.club.entity.Payment;
import com.club.service.PaymentService;
import com.club.vo.PaymentVO;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.util.List;

/**
 * 缴费Controller
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@RestController
@RequestMapping("/payment")
public class PaymentController {

    @Resource
    private PaymentService paymentService;

    /**
     * 创建缴费记录
     */
    @PostMapping
    public Result createPayment(@RequestParam Integer userId, @RequestParam Integer activityId) {
        try {
            boolean success = paymentService.createPayment(userId, activityId);
            return success ? Result.success("缴费记录创建成功") : Result.error("创建失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 完成支付
     */
    @PutMapping("/{paymentId}/complete")
    public Result completePayment(@PathVariable Integer paymentId) {
        try {
            boolean success = paymentService.completePayment(paymentId);
            return success ? Result.success("支付成功") : Result.error("支付失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取缴费状态
     */
    @GetMapping
    public Result<Payment> getPaymentStatus(@RequestParam Integer userId, @RequestParam Integer activityId) {
        try {
            Payment payment = paymentService.getPaymentStatus(userId, activityId);
            if (payment == null) {
                return Result.success("未找到缴费记录", null);
            }
            return Result.success(payment);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取用户的所有缴费记录
     */
    @GetMapping("/user/{userId}")
    public Result<List<PaymentVO>> getUserPayments(@PathVariable Integer userId) {
        try {
            List<PaymentVO> payments = paymentService.getUserPayments(userId);
            return Result.success(payments);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
