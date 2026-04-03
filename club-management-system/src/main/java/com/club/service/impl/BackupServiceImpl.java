package com.club.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.club.entity.Backup;
import com.club.mapper.BackupMapper;
import com.club.service.BackupService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * 备份Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Slf4j
@Service
public class BackupServiceImpl implements BackupService {

    @Resource
    private BackupMapper backupMapper;

    @Value("${spring.datasource.url}")
    private String dbUrl;

    @Value("${spring.datasource.username}")
    private String dbUsername;

    @Value("${spring.datasource.password}")
    private String dbPassword;

    // 备份文件存储目录
    private static final String BACKUP_DIR = "backup";

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Backup createBackup(String description) {
        try {
            // 创建备份目录
            File backupDir = new File(BACKUP_DIR);
            if (!backupDir.exists()) {
                backupDir.mkdirs();
            }

            // 生成备份文件名
            String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
            String fileName = "club_backup_" + timestamp + ".sql";
            String filePath = BACKUP_DIR + File.separator + fileName;

            // 从JDBC URL中提取数据库名
            String dbName = extractDatabaseName(dbUrl);

            // 执行mysqldump命令
            String[] command = {
                    "mysqldump",
                    "-u" + dbUsername,
                    "-p" + dbPassword,
                    "--single-transaction",
                    "--routines",
                    "--triggers",
                    dbName
            };

            ProcessBuilder processBuilder = new ProcessBuilder(command);
            processBuilder.redirectOutput(new File(filePath));
            processBuilder.redirectErrorStream(true);

            Process process = processBuilder.start();
            int exitCode = process.waitFor();

            if (exitCode != 0) {
                log.error("备份失败，退出码: {}", exitCode);
                throw new RuntimeException("数据库备份失败");
            }

            // 获取文件大小
            File backupFile = new File(filePath);
            long fileSize = backupFile.length();

            // 记录备份信息
            Backup backup = new Backup();
            backup.setFileName(fileName);
            backup.setFilePath(filePath);
            backup.setFileSize(fileSize);
            backup.setDescription(description);
            backup.setStatus("success");
            backup.setCreateTime(LocalDateTime.now());

            backupMapper.insert(backup);

            log.info("数据库备份成功: {}", fileName);
            return backup;

        } catch (Exception e) {
            log.error("创建备份失败", e);

            // 记录失败的备份
            Backup failedBackup = new Backup();
            failedBackup.setFileName("backup_failed_" + System.currentTimeMillis());
            failedBackup.setFilePath("");
            failedBackup.setFileSize(0L);
            failedBackup.setDescription(description + " (失败: " + e.getMessage() + ")");
            failedBackup.setStatus("failed");
            failedBackup.setCreateTime(LocalDateTime.now());
            backupMapper.insert(failedBackup);

            throw new RuntimeException("创建备份失败: " + e.getMessage());
        }
    }

    @Override
    public List<Backup> getAllBackups() {
        QueryWrapper<Backup> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("create_time");
        return backupMapper.selectList(queryWrapper);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean restoreBackup(Integer backupId) {
        try {
            Backup backup = backupMapper.selectById(backupId);
            if (backup == null) {
                throw new RuntimeException("备份记录不存在");
            }

            if (!"success".equals(backup.getStatus())) {
                throw new RuntimeException("该备份状态异常，无法恢复");
            }

            File backupFile = new File(backup.getFilePath());
            if (!backupFile.exists()) {
                throw new RuntimeException("备份文件不存在");
            }

            // 从JDBC URL中提取数据库名
            String dbName = extractDatabaseName(dbUrl);

            // 执行mysql命令恢复数据库
            String[] command = {
                    "mysql",
                    "-u" + dbUsername,
                    "-p" + dbPassword,
                    dbName
            };

            ProcessBuilder processBuilder = new ProcessBuilder(command);
            processBuilder.redirectInput(backupFile);
            processBuilder.redirectErrorStream(true);

            Process process = processBuilder.start();

            // 读取输出
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                log.info(line);
            }

            int exitCode = process.waitFor();

            if (exitCode != 0) {
                log.error("恢复失败，退出码: {}", exitCode);
                throw new RuntimeException("数据库恢复失败");
            }

            log.info("数据库恢复成功: {}", backup.getFileName());
            return true;

        } catch (Exception e) {
            log.error("恢复备份失败", e);
            throw new RuntimeException("恢复备份失败: " + e.getMessage());
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteBackup(Integer backupId) {
        try {
            Backup backup = backupMapper.selectById(backupId);
            if (backup == null) {
                throw new RuntimeException("备份记录不存在");
            }

            // 删除备份文件
            if (backup.getFilePath() != null && !backup.getFilePath().isEmpty()) {
                File backupFile = new File(backup.getFilePath());
                if (backupFile.exists()) {
                    backupFile.delete();
                }
            }

            // 删除数据库记录
            return backupMapper.deleteById(backupId) > 0;

        } catch (Exception e) {
            log.error("删除备份失败", e);
            throw new RuntimeException("删除备份失败: " + e.getMessage());
        }
    }

    /**
     * 从JDBC URL中提取数据库名
     */
    private String extractDatabaseName(String jdbcUrl) {
        // jdbc:mysql://localhost:3306/club_management_system?...
        String[] parts = jdbcUrl.split("/");
        if (parts.length >= 4) {
            String dbPart = parts[3];
            // 移除查询参数
            int questionMarkIndex = dbPart.indexOf('?');
            if (questionMarkIndex > 0) {
                return dbPart.substring(0, questionMarkIndex);
            }
            return dbPart;
        }
        throw new RuntimeException("无法从JDBC URL中提取数据库名: " + jdbcUrl);
    }
}
