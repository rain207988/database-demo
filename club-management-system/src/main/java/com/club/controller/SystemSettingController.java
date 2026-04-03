package com.club.controller;

import com.club.common.Result;
import com.club.entity.SystemSetting;
import com.club.service.SystemSettingService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 系统设置Controller
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@RestController
@RequestMapping("/settings")
public class SystemSettingController {

    @Resource
    private SystemSettingService systemSettingService;

    /**
     * 获取所有系统设置
     */
    @GetMapping
    public Result<List<SystemSetting>> getAllSettings() {
        try {
            List<SystemSetting> settings = systemSettingService.getAllSettings();
            return Result.success(settings);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 根据分类获取设置
     */
    @GetMapping("/category/{category}")
    public Result<List<SystemSetting>> getSettingsByCategory(@PathVariable String category) {
        try {
            List<SystemSetting> settings = systemSettingService.getSettingsByCategory(category);
            return Result.success(settings);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 根据键获取设置
     */
    @GetMapping("/{key}")
    public Result<SystemSetting> getSettingByKey(@PathVariable String key) {
        try {
            SystemSetting setting = systemSettingService.getSettingByKey(key);
            return Result.success(setting);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新设置值
     */
    @PutMapping("/{key}")
    public Result updateSetting(@PathVariable String key, @RequestParam String value) {
        try {
            boolean success = systemSettingService.updateSetting(key, value);
            return success ? Result.success("更新成功") : Result.error("更新失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 批量更新设置
     */
    @PutMapping("/batch")
    public Result batchUpdateSettings(@RequestBody List<SystemSetting> settings) {
        try {
            boolean success = systemSettingService.batchUpdateSettings(settings);
            return success ? Result.success("批量更新成功") : Result.error("更新失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
