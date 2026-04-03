package com.club.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.club.dto.ActivityDTO;
import com.club.entity.Activity;
import com.club.entity.Attendance;
import com.club.entity.Membership;
import com.club.entity.Registration;
import com.club.mapper.ActivityMapper;
import com.club.mapper.AttendanceMapper;
import com.club.mapper.MembershipMapper;
import com.club.mapper.RegistrationMapper;
import com.club.mapper.PaymentMapper;
import com.club.entity.Payment;
import com.club.service.ActivityService;
import com.club.vo.ActivityVO;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 活动Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Service
public class ActivityServiceImpl implements ActivityService {

    @Resource
    private ActivityMapper activityMapper;

    @Resource
    private RegistrationMapper registrationMapper;

    @Resource
    private MembershipMapper membershipMapper;

    @Resource
    private AttendanceMapper attendanceMapper;

    @Resource
    private PaymentMapper paymentMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean createActivity(ActivityDTO activityDTO) {
        Activity activity = new Activity();
        BeanUtils.copyProperties(activityDTO, activity);
        activity.setStatus("upcoming");
        activity.setCreatedAt(LocalDateTime.now());
        return activityMapper.insert(activity) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateActivity(ActivityDTO activityDTO) {
        Activity activity = new Activity();
        BeanUtils.copyProperties(activityDTO, activity);
        return activityMapper.updateById(activity) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteActivity(Integer activityId) {
        return activityMapper.deleteById(activityId) > 0;
    }

    @Override
    public ActivityVO getActivityDetail(Integer activityId, Integer userId) {
        return activityMapper.selectActivityDetail(activityId, userId);
    }

    @Override
    public List<ActivityVO> getClubActivities(Integer clubId, Integer userId) {
        return activityMapper.selectClubActivities(clubId, userId);
    }

    @Override
    public Page<ActivityVO> getUpcomingActivities(Integer userId, Page<ActivityVO> page) {
        List<ActivityVO> list = activityMapper.selectUpcomingActivities(userId);
        page.setRecords(list);
        page.setTotal(list.size());
        return page;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean registerActivity(Integer userId, Integer activityId) {
        // 1. 检查活动是否存在
        Activity activity = activityMapper.selectById(activityId);
        if (activity == null) {
            throw new RuntimeException("活动不存在");
        }

        // 2. 检查活动状态
        if (!"upcoming".equals(activity.getStatus())) {
            throw new RuntimeException("活动不在报名期");
        }

        // 3. 检查是否是社团成员
        Membership membership = membershipMapper.selectByUserAndClub(userId, activity.getClubId());
        if (membership == null || !"active".equals(membership.getStatus())) {
            throw new RuntimeException("您不是该社团成员，无法报名");
        }

        // 4. 检查是否已报名
        Registration existingReg = registrationMapper.selectByUserAndActivity(userId, activityId);
        if (existingReg != null) {
            if ("registered".equals(existingReg.getStatus()) || "attended".equals(existingReg.getStatus())) {
                throw new RuntimeException("您已报名此活动");
            }
            // 如果是 cancelled，则允许重新报名（后续会更新状态）
        }

        // 5. 检查人数限制
        if (activity.getMaxParticipants() != null) {
            Integer count = registrationMapper.countByActivity(activityId);
            if (count >= activity.getMaxParticipants()) {
                throw new RuntimeException("活动已满员");
            }
        }

        boolean success;
        if (existingReg != null && "cancelled".equals(existingReg.getStatus())) {
            // 6a. 重新激活报名记录
            existingReg.setRegistrationTime(LocalDateTime.now());
            existingReg.setStatus("registered");
            success = registrationMapper.updateById(existingReg) > 0;
        } else {
            // 6b. 创建全新报名记录
            Registration registration = new Registration();
            registration.setUserId(userId);
            registration.setActivityId(activityId);
            registration.setRegistrationTime(LocalDateTime.now());
            registration.setStatus("registered");
            success = registrationMapper.insert(registration) > 0;
        }

        // 7. 如果活动有费用，自动创建缴费记录
        if (success && activity.getFee() != null && activity.getFee().compareTo(java.math.BigDecimal.ZERO) > 0) {
            Payment payment = new Payment();
            payment.setUserId(userId);
            payment.setActivityId(activityId);
            payment.setAmount(activity.getFee());
            payment.setStatus("pending");
            paymentMapper.insert(payment);
        }

        return success;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean cancelRegistration(Integer userId, Integer activityId) {
        Registration registration = registrationMapper.selectByUserAndActivity(userId, activityId);
        if (registration == null) {
            throw new RuntimeException("未找到报名记录");
        }

        registration.setStatus("cancelled");
        return registrationMapper.updateById(registration) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean checkIn(Integer userId, Integer activityId) {
        // 1. 检查是否已报名
        Registration registration = registrationMapper.selectByUserAndActivity(userId, activityId);
        if (registration == null || !"registered".equals(registration.getStatus())) {
            throw new RuntimeException("您未报名此活动");
        }

        // 2. 检查活动状态
        Activity activity = activityMapper.selectById(activityId);
        if (!"upcoming".equals(activity.getStatus()) && !"ongoing".equals(activity.getStatus())) {
            throw new RuntimeException("活动未开始或已结束");
        }

        // 3. 检查是否已签到
        QueryWrapper<Attendance> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("user_id", userId).eq("activity_id", activityId);
        Attendance existingAttendance = attendanceMapper.selectOne(queryWrapper);
        if (existingAttendance != null) {
            throw new RuntimeException("您已签到");
        }

        // 4. 如果是收费活动，检查是否已缴费
        if (activity.getFee() != null && activity.getFee().compareTo(java.math.BigDecimal.ZERO) > 0) {
            Payment payment = paymentMapper.selectPaymentByUserAndActivity(userId, activityId);
            if (payment == null || !"paid".equals(payment.getStatus())) {
                throw new RuntimeException("该活动需缴费且您尚未完成支付，无法签到");
            }
        }

        // 5. 创建签到记录
        Attendance attendance = new Attendance();
        attendance.setUserId(userId);
        attendance.setActivityId(activityId);
        attendance.setCheckInTime(LocalDateTime.now());

        // 5. 更新报名状态为已参加
        registration.setStatus("attended");
        registrationMapper.updateById(registration);

        return attendanceMapper.insert(attendance) > 0;
    }

    @Override
    public List<ActivityVO> getUserRegisteredActivities(Integer userId) {
        return activityMapper.selectUserRegisteredActivities(userId);
    }
}
