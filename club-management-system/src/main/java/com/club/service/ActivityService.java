package com.club.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.club.dto.ActivityDTO;
import com.club.entity.Activity;
import com.club.vo.ActivityVO;
import java.util.List;

/**
 * 活动Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
public interface ActivityService {

    /**
     * 创建活动
     * 
     * @param activityDTO 活动信息
     * @return 是否成功
     */
    boolean createActivity(ActivityDTO activityDTO);

    /**
     * 更新活动
     * 
     * @param activityDTO 活动信息
     * @return 是否成功
     */
    boolean updateActivity(ActivityDTO activityDTO);

    /**
     * 删除活动
     * 
     * @param activityId 活动ID
     * @return 是否成功
     */
    boolean deleteActivity(Integer activityId);

    /**
     * 查询活动详情
     * 
     * @param activityId 活动ID
     * @param userId     当前用户ID
     * @return 活动详情
     */
    ActivityVO getActivityDetail(Integer activityId, Integer userId);

    /**
     * 查询社团活动列表
     * 
     * @param clubId 社团ID
     * @param userId 当前用户ID
     * @return 活动列表
     */
    List<ActivityVO> getClubActivities(Integer clubId, Integer userId);

    /**
     * 查询即将开始的活动
     * 
     * @param userId 当前用户ID
     * @param page   分页参数
     * @return 活动列表
     */
    Page<ActivityVO> getUpcomingActivities(Integer userId, Page<ActivityVO> page);

    /**
     * 报名参加活动
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 是否成功
     */
    boolean registerActivity(Integer userId, Integer activityId);

    /**
     * 取消报名
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 是否成功
     */
    boolean cancelRegistration(Integer userId, Integer activityId);

    /**
     * 活动签到
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 是否成功
     */
    boolean checkIn(Integer userId, Integer activityId);

    /**
     * 查询用户已报名的活动
     * 
     * @param userId 用户ID
     * @return 活动列表
     */
    List<ActivityVO> getUserRegisteredActivities(Integer userId);
}
