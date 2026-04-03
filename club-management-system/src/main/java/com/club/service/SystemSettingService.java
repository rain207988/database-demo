package com.club.service;

import com.club.entity.SystemSetting;
import java.util.List;

/**
 * 系统设置Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
public interface SystemSettingService {

    /**
     * 获取所有系统设置
     * 
     * @return 设置列表
     */
    List<SystemSetting> getAllSettings();

    /**
     * 根据分类获取设置
     * 
     * @param category 分类
     * @return 设置列表
     */
    List<SystemSetting> getSettingsByCategory(String category);

    /**
     * 根据键获取设置
     * 
     * @param key 设置键
     * @return 系统设置
     */
    SystemSetting getSettingByKey(String key);

    /**
     * 更新设置值
     * 
     * @param key   设置键
     * @param value 设置值
     * @return 是否成功
     */
    boolean updateSetting(String key, String value);

    /**
     * 批量更新设置
     * 
     * @param settings 设置列表
     * @return 是否成功
     */
    boolean batchUpdateSettings(List<SystemSetting> settings);
}
