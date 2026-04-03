package com.club.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.club.entity.SystemSetting;
import com.club.mapper.SystemSettingMapper;
import com.club.service.SystemSettingService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.List;

/**
 * 系统设置Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Service
public class SystemSettingServiceImpl implements SystemSettingService {

    @Resource
    private SystemSettingMapper systemSettingMapper;

    @Override
    public List<SystemSetting> getAllSettings() {
        return systemSettingMapper.selectList(null);
    }

    @Override
    public List<SystemSetting> getSettingsByCategory(String category) {
        return systemSettingMapper.selectByCategory(category);
    }

    @Override
    public SystemSetting getSettingByKey(String key) {
        return systemSettingMapper.selectByKey(key);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateSetting(String key, String value) {
        SystemSetting setting = systemSettingMapper.selectByKey(key);
        if (setting == null) {
            throw new RuntimeException("设置项不存在: " + key);
        }

        setting.setSettingValue(value);
        return systemSettingMapper.updateById(setting) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean batchUpdateSettings(List<SystemSetting> settings) {
        for (SystemSetting setting : settings) {
            SystemSetting existing = systemSettingMapper.selectByKey(setting.getSettingKey());
            if (existing != null) {
                existing.setSettingValue(setting.getSettingValue());
                systemSettingMapper.updateById(existing);
            }
        }
        return true;
    }
}
