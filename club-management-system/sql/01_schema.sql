-- ========================================
-- 社团管理系统数据库创建脚本
-- Database: club_management_system
-- Author: Database Design Team
-- Date: 2026-01-25
-- ========================================

-- 删除已存在的数据库并重新创建
DROP DATABASE IF EXISTS club_management_system;
CREATE DATABASE club_management_system 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;

USE club_management_system;

-- ========================================
-- 1. 用户表 (users)
-- ========================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    student_id VARCHAR(20) NOT NULL UNIQUE COMMENT '学号',
    username VARCHAR(50) NOT NULL COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码(加密存储)',
    real_name VARCHAR(50) NOT NULL COMMENT '真实姓名',
    role ENUM('member', 'president', 'admin') NOT NULL DEFAULT 'member' COMMENT '角色',
    phone VARCHAR(20) COMMENT '联系电话',
    email VARCHAR(100) COMMENT '邮箱地址',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_student_id (student_id),
    INDEX idx_role (role)
) ENGINE=InnoDB COMMENT='用户信息表';

-- ========================================
-- 2. 社团表 (clubs)
-- ========================================
CREATE TABLE clubs (
    club_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '社团ID',
    club_name VARCHAR(100) NOT NULL COMMENT '社团名称',
    description TEXT COMMENT '社团简介',
    president_id INT NOT NULL COMMENT '社长ID',
    founded_date DATE COMMENT '成立日期',
    location VARCHAR(200) COMMENT '活动场地',
    contact VARCHAR(100) COMMENT '联系方式',
    status ENUM('pending', 'active', 'inactive') NOT NULL DEFAULT 'pending' COMMENT '状态: pending-待审核, active-活跃, inactive-停用',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (president_id) REFERENCES users(user_id) ON DELETE RESTRICT,
    INDEX idx_status (status),
    INDEX idx_president (president_id)
) ENGINE=InnoDB COMMENT='社团信息表';

-- ========================================
-- 3. 成员关系表 (memberships)
-- ========================================
CREATE TABLE memberships (
    membership_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '成员关系ID',
    user_id INT NOT NULL COMMENT '用户ID',
    club_id INT NOT NULL COMMENT '社团ID',
    join_date DATE NOT NULL DEFAULT (CURRENT_DATE) COMMENT '加入日期',
    status ENUM('pending', 'active', 'rejected', 'quit') NOT NULL DEFAULT 'pending' COMMENT '状态',
    role ENUM('member', 'president', 'vice_president') NOT NULL DEFAULT 'member' COMMENT '社团内角色',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (club_id) REFERENCES clubs(club_id) ON DELETE CASCADE,
    UNIQUE KEY uk_user_club (user_id, club_id),
    INDEX idx_status (status),
    INDEX idx_user (user_id),
    INDEX idx_club (club_id)
) ENGINE=InnoDB COMMENT='社团成员关系表';

-- ========================================
-- 4. 活动表 (activities)
-- ========================================
CREATE TABLE activities (
    activity_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '活动ID',
    club_id INT NOT NULL COMMENT '所属社团ID',
    title VARCHAR(200) NOT NULL COMMENT '活动标题',
    description TEXT COMMENT '活动描述',
    start_time DATETIME NOT NULL COMMENT '开始时间',
    end_time DATETIME COMMENT '结束时间',
    location VARCHAR(200) COMMENT '活动地点',
    max_participants INT COMMENT '最大参与人数',
    fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00 COMMENT '活动费用',
    status ENUM('upcoming', 'ongoing', 'finished', 'cancelled') NOT NULL DEFAULT 'upcoming' COMMENT '状态',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    FOREIGN KEY (club_id) REFERENCES clubs(club_id) ON DELETE CASCADE,
    CHECK (fee >= 0),
    CHECK (max_participants IS NULL OR max_participants > 0),
    INDEX idx_club (club_id),
    INDEX idx_start_time (start_time),
    INDEX idx_status (status),
    INDEX idx_club_time (club_id, start_time)
) ENGINE=InnoDB COMMENT='活动信息表';

-- ========================================
-- 5. 活动报名表 (registrations)
-- ========================================
CREATE TABLE registrations (
    registration_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '报名ID',
    user_id INT NOT NULL COMMENT '用户ID',
    activity_id INT NOT NULL COMMENT '活动ID',
    registration_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '报名时间',
    status ENUM('registered', 'cancelled', 'attended') NOT NULL DEFAULT 'registered' COMMENT '状态',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (activity_id) REFERENCES activities(activity_id) ON DELETE CASCADE,
    UNIQUE KEY uk_user_activity (user_id, activity_id),
    INDEX idx_user (user_id),
    INDEX idx_activity (activity_id),
    INDEX idx_status (status)
) ENGINE=InnoDB COMMENT='活动报名表';

-- ========================================
-- 6. 签到记录表 (attendances)
-- ========================================
CREATE TABLE attendances (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '签到ID',
    user_id INT NOT NULL COMMENT '用户ID',
    activity_id INT NOT NULL COMMENT '活动ID',
    check_in_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '签到时间',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (activity_id) REFERENCES activities(activity_id) ON DELETE CASCADE,
    UNIQUE KEY uk_user_activity (user_id, activity_id),
    INDEX idx_user (user_id),
    INDEX idx_activity (activity_id)
) ENGINE=InnoDB COMMENT='活动签到记录表';

-- ========================================
-- 7. 缴费记录表 (payments)
-- ========================================
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY COMMENT '缴费ID',
    user_id INT NOT NULL COMMENT '用户ID',
    activity_id INT NOT NULL COMMENT '活动ID',
    amount DECIMAL(10, 2) NOT NULL COMMENT '金额',
    payment_time DATETIME COMMENT '支付时间',
    status ENUM('pending', 'paid', 'refunded') NOT NULL DEFAULT 'pending' COMMENT '状态',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (activity_id) REFERENCES activities(activity_id) ON DELETE CASCADE,
    CHECK (amount >= 0),
    INDEX idx_user (user_id),
    INDEX idx_activity (activity_id),
    INDEX idx_status (status)
) ENGINE=InnoDB COMMENT='活动缴费记录表';

-- ========================================
-- 显示所有表结构
-- ========================================
SHOW TABLES;

-- ========================================
-- 查看表结构详情
-- ========================================
DESC users;
DESC clubs;
DESC memberships;
DESC activities;
DESC registrations;
DESC attendances;
DESC payments;
