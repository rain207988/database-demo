package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Payment;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 缴费记录Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface PaymentMapper extends BaseMapper<Payment> {

    /**
     * 查询用户的缴费记录（含活动信息）
     * 
     * @param userId 用户ID
     * @return 缴费记录列表
     */
    List<com.club.vo.PaymentVO> selectUserPaymentsWithActivityInfo(@Param("userId") Integer userId);

    /**
     * 查询用户某活动的缴费记录
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 缴费记录
     */
    Payment selectPaymentByUserAndActivity(@Param("userId") Integer userId, @Param("activityId") Integer activityId);
}
