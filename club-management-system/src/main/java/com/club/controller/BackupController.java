package com.club.controller;

import com.club.common.Result;
import com.club.entity.Backup;
import com.club.service.BackupService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 数据备份Controller
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@RestController
@RequestMapping("/backup")
public class BackupController {

    @Resource
    private BackupService backupService;

    /**
     * 创建数据库备份
     */
    @PostMapping("/create")
    public Result<Backup> createBackup(@RequestParam(required = false) String description) {
        try {
            Backup backup = backupService.createBackup(description);
            return Result.success(backup);
        } catch (Exception e) {
            return Result.error("备份失败: " + e.getMessage());
        }
    }

    /**
     * 获取所有备份列表
     */
    @GetMapping("/list")
    public Result<List<Backup>> getAllBackups() {
        try {
            List<Backup> backups = backupService.getAllBackups();
            return Result.success(backups);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 恢复数据库
     */
    @PostMapping("/restore/{backupId}")
    public Result restoreBackup(@PathVariable Integer backupId) {
        try {
            boolean success = backupService.restoreBackup(backupId);
            return success ? Result.success("数据库恢复成功") : Result.error("恢复失败");
        } catch (Exception e) {
            return Result.error("恢复失败: " + e.getMessage());
        }
    }

    /**
     * 删除备份
     */
    @DeleteMapping("/{backupId}")
    public Result deleteBackup(@PathVariable Integer backupId) {
        try {
            boolean success = backupService.deleteBackup(backupId);
            return success ? Result.success("删除成功") : Result.error("删除失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
