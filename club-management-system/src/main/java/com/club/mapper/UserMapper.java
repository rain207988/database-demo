package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 用户Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface UserMapper extends BaseMapper<User> {

    /**
     * 根据学号查询用户
     * 
     * @param studentId 学号
     * @return 用户信息
     */
    User selectByStudentId(@Param("studentId") String studentId);
}
