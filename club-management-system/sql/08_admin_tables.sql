-- ========================================
-- 新增表: 备份记录表 (backups)
-- ========================================
CREATE TABLE backups (
    backup_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '备份ID',
    file_name VARCHAR(255) NOT NULL COMMENT '备份文件名',
    file_path VARCHAR(500) NOT NULL COMMENT '备份文件路径',
    file_size BIGINT COMMENT '文件大小(字节)',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '备份时间',
    description VARCHAR(500) COMMENT '备份描述',
    status ENUM('success', 'failed') NOT NULL DEFAULT 'success' COMMENT '备份状态',
    INDEX idx_create_time (create_time)
) ENGINE=InnoDB COMMENT='数据备份记录表';

-- ========================================
-- 新增表: 系统设置表 (system_settings)
-- ========================================
CREATE TABLE system_settings (
    setting_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '设置ID',
    setting_key VARCHAR(100) NOT NULL UNIQUE COMMENT '设置键',
    setting_value VARCHAR(500) COMMENT '设置值',
    description VARCHAR(500) COMMENT '设置描述',
    category VARCHAR(50) COMMENT '设置分类',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_category (category)
) ENGINE=InnoDB COMMENT='系统设置表';

-- ========================================
-- 插入默认系统设置
-- ========================================
INSERT INTO system_settings (setting_key, setting_value, description, category) VALUES
('club_require_approval', 'true', '社团创建是否需要审核', '社团管理'),
('max_club_count', '100', '系统最大社团数量', '社团管理'),
('default_max_participants', '50', '活动默认最大参与人数', '活动管理'),
('email_notification_enabled', 'false', '是否启用邮件通知', '系统通知'),
('system_maintenance_mode', 'false', '系统维护模式', '系统设置');
