package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Registration;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 活动报名Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface RegistrationMapper extends BaseMapper<Registration> {

    /**
     * 查询用户是否已报名某活动
     * 
     * @param userId     用户ID
     * @param activityId 活动ID
     * @return 报名记录
     */
    Registration selectByUserAndActivity(@Param("userId") Integer userId, @Param("activityId") Integer activityId);

    /**
     * 统计活动报名人数
     * 
     * @param activityId 活动ID
     * @return 报名人数
     */
    Integer countByActivity(@Param("activityId") Integer activityId);
}
