package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Activity;
import com.club.vo.ActivityVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 活动Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface ActivityMapper extends BaseMapper<Activity> {

    /**
     * 查询活动详情（含统计信息）
     * 
     * @param activityId 活动ID
     * @param userId     当前用户ID（用于判断是否已报名）
     * @return 活动详情
     */
    ActivityVO selectActivityDetail(@Param("activityId") Integer activityId, @Param("userId") Integer userId);

    /**
     * 查询社团活动列表（含统计信息）
     * 
     * @param clubId 社团ID
     * @param userId 当前用户ID
     * @return 活动列表
     */
    List<ActivityVO> selectClubActivities(@Param("clubId") Integer clubId, @Param("userId") Integer userId);

    /**
     * 查询即将开始的活动
     * 
     * @param userId 当前用户ID
     * @return 活动列表
     */
    List<ActivityVO> selectUpcomingActivities(@Param("userId") Integer userId);

    /**
     * 查询用户已报名的活动
     * 
     * @param userId 用户ID
     * @return 活动列表
     */
    List<ActivityVO> selectUserRegisteredActivities(@Param("userId") Integer userId);
}
