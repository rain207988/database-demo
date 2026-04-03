package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Attendance;
import org.apache.ibatis.annotations.Mapper;

/**
 * 签到记录Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface AttendanceMapper extends BaseMapper<Attendance> {

}
