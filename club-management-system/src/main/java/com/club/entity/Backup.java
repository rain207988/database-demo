package com.club.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 备份记录实体类
 * 对应数据库表: backups
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
@TableName("backups")
public class Backup implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 备份ID
     */
    @TableId(value = "backup_id", type = IdType.AUTO)
    private Integer backupId;

    /**
     * 备份文件名
     */
    @TableField("file_name")
    private String fileName;

    /**
     * 备份文件路径
     */
    @TableField("file_path")
    private String filePath;

    /**
     * 文件大小(字节)
     */
    @TableField("file_size")
    private Long fileSize;

    /**
     * 备份时间
     */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 备份描述
     */
    @TableField("description")
    private String description;

    /**
     * 备份状态: success-成功, failed-失败
     */
    @TableField("status")
    private String status;
}
