package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.SystemSetting;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 系统设置Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Mapper
public interface SystemSettingMapper extends BaseMapper<SystemSetting> {

    /**
     * 根据设置键查询设置
     * 
     * @param key 设置键
     * @return 系统设置
     */
    SystemSetting selectByKey(@Param("key") String key);

    /**
     * 根据分类查询设置列表
     * 
     * @param category 分类
     * @return 设置列表
     */
    List<SystemSetting> selectByCategory(@Param("category") String category);
}
