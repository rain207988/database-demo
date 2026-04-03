package com.club.service;

import com.club.entity.Backup;
import java.util.List;

/**
 * 备份Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
public interface BackupService {

    /**
     * 创建数据库备份
     * 
     * @param description 备份描述
     * @return 备份记录
     */
    Backup createBackup(String description);

    /**
     * 获取所有备份列表
     * 
     * @return 备份列表
     */
    List<Backup> getAllBackups();

    /**
     * 恢复数据库
     * 
     * @param backupId 备份ID
     * @return 是否成功
     */
    boolean restoreBackup(Integer backupId);

    /**
     * 删除备份
     * 
     * @param backupId 备份ID
     * @return 是否成功
     */
    boolean deleteBackup(Integer backupId);
}
