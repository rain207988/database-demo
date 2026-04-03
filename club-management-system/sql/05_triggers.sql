-- ========================================
-- 社团管理系统触发器定义
-- File: 05_triggers.sql
-- ========================================

USE club_management_system;

DELIMITER $$

-- ========================================
-- 触发器1: 检查社团社长唯一性
-- 功能: 确保一个社团只能有一个社长
-- 时机: 插入或更新成员关系时
-- ========================================
DROP TRIGGER IF EXISTS trg_check_club_president_insert$$
CREATE TRIGGER trg_check_club_president_insert
BEFORE INSERT ON memberships
FOR EACH ROW
BEGIN
    DECLARE v_president_count INT;
    
    -- 如果新插入的角色是社长
    IF NEW.role = 'president' THEN
        -- 检查该社团是否已有社长
        SELECT COUNT(*) INTO v_president_count
        FROM memberships
        WHERE club_id = NEW.club_id 
          AND role = 'president' 
          AND status = 'active';
        
        IF v_president_count > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '该社团已有社长，一个社团只能有一个社长';
        END IF;
    END IF;
END$$

DROP TRIGGER IF EXISTS trg_check_club_president_update$$
CREATE TRIGGER trg_check_club_president_update
BEFORE UPDATE ON memberships
FOR EACH ROW
BEGIN
    DECLARE v_president_count INT;
    
    -- 如果将角色更新为社长
    IF NEW.role = 'president' AND OLD.role != 'president' THEN
        -- 检查该社团是否已有社长
        SELECT COUNT(*) INTO v_president_count
        FROM memberships
        WHERE club_id = NEW.club_id 
          AND role = 'president' 
          AND status = 'active'
          AND membership_id != NEW.membership_id;
        
        IF v_president_count > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '该社团已有社长，一个社团只能有一个社长';
        END IF;
    END IF;
END$$

-- ========================================
-- 触发器2: 检查活动报名人数限制
-- 功能: 确保报名人数不超过活动最大参与人数
-- 时机: 插入报名记录时
-- ========================================
DROP TRIGGER IF EXISTS trg_check_activity_capacity$$
CREATE TRIGGER trg_check_activity_capacity
BEFORE INSERT ON registrations
FOR EACH ROW
BEGIN
    DECLARE v_max_participants INT;
    DECLARE v_current_count INT;
    
    -- 获取活动的最大参与人数
    SELECT max_participants INTO v_max_participants
    FROM activities
    WHERE activity_id = NEW.activity_id;
    
    -- 如果设置了人数限制
    IF v_max_participants IS NOT NULL THEN
        -- 统计当前报名人数（不包括已取消的）
        SELECT COUNT(*) INTO v_current_count
        FROM registrations
        WHERE activity_id = NEW.activity_id 
          AND status = 'registered';
        
        -- 检查是否超员
        IF v_current_count >= v_max_participants THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '活动已满员，无法报名';
        END IF;
    END IF;
END$$

-- ========================================
-- 触发器3: 自动创建支付记录
-- 功能: 当用户报名收费活动时，自动创建待支付记录
-- 时机: 插入报名记录后
-- ========================================
DROP TRIGGER IF EXISTS trg_create_payment_record$$
CREATE TRIGGER trg_create_payment_record
AFTER INSERT ON registrations
FOR EACH ROW
BEGIN
    DECLARE v_fee DECIMAL(10,2);
    
    -- 获取活动费用
    SELECT fee INTO v_fee
    FROM activities
    WHERE activity_id = NEW.activity_id;
    
    -- 如果活动收费，创建支付记录
    IF v_fee > 0 THEN
        INSERT INTO payments(user_id, activity_id, amount, status)
        VALUES (NEW.user_id, NEW.activity_id, v_fee, 'pending')
        ON DUPLICATE KEY UPDATE status = 'pending';
    END IF;
END$$

-- ========================================
-- 触发器4: 防止删除有成员的社团
-- 功能: 如果社团还有活跃成员，不允许删除
-- 时机: 删除社团前
-- ========================================
DROP TRIGGER IF EXISTS trg_prevent_delete_club_with_members$$
CREATE TRIGGER trg_prevent_delete_club_with_members
BEFORE DELETE ON clubs
FOR EACH ROW
BEGIN
    DECLARE v_member_count INT;
    
    -- 统计活跃成员数
    SELECT COUNT(*) INTO v_member_count
    FROM memberships
    WHERE club_id = OLD.club_id 
      AND status = 'active';
    
    -- 如果还有活跃成员，不允许删除
    IF v_member_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '该社团还有活跃成员，无法删除';
    END IF;
END$$

-- ========================================
-- 触发器5: 更新报名状态为已参加
-- 功能: 当用户签到后，自动将报名状态更新为已参加
-- 时机: 插入签到记录后
-- ========================================
DROP TRIGGER IF EXISTS trg_update_registration_after_checkin$$
CREATE TRIGGER trg_update_registration_after_checkin
AFTER INSERT ON attendances
FOR EACH ROW
BEGIN
    -- 更新对应的报名记录状态为已参加
    UPDATE registrations
    SET status = 'attended'
    WHERE user_id = NEW.user_id 
      AND activity_id = NEW.activity_id
      AND status = 'registered';
END$$

-- ========================================
-- 触发器6: 验证活动时间逻辑
-- 功能: 确保活动开始时间早于结束时间
-- 时机: 插入或更新活动时
-- ========================================
DROP TRIGGER IF EXISTS trg_validate_activity_time_insert$$
CREATE TRIGGER trg_validate_activity_time_insert
BEFORE INSERT ON activities
FOR EACH ROW
BEGIN
    -- 如果设置了结束时间，检查时间逻辑
    IF NEW.end_time IS NOT NULL AND NEW.end_time <= NEW.start_time THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '活动结束时间必须晚于开始时间';
    END IF;
    
    -- 检查开始时间是否在未来（可选，根据需求启用）
    -- IF NEW.start_time < NOW() THEN
    --     SIGNAL SQLSTATE '45000'
    --     SET MESSAGE_TEXT = '活动开始时间不能早于当前时间';
    -- END IF;
END$$

DROP TRIGGER IF EXISTS trg_validate_activity_time_update$$
CREATE TRIGGER trg_validate_activity_time_update
BEFORE UPDATE ON activities
FOR EACH ROW
BEGIN
    -- 如果设置了结束时间，检查时间逻辑
    IF NEW.end_time IS NOT NULL AND NEW.end_time <= NEW.start_time THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '活动结束时间必须晚于开始时间';
    END IF;
END$$

-- ========================================
-- 触发器7: 自动记录社团状态变更
-- 功能: 当社团状态从pending变为active时，记录审核通过时间
-- 说明: 这里演示如何添加审核日志（需要先创建日志表）
-- ========================================

-- 创建审核日志表
DROP TABLE IF EXISTS club_audit_log$$
CREATE TABLE club_audit_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    club_id INT NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_club (club_id)
) ENGINE=InnoDB COMMENT='社团审核日志表'$$

DROP TRIGGER IF EXISTS trg_log_club_status_change$$
CREATE TRIGGER trg_log_club_status_change
AFTER UPDATE ON clubs
FOR EACH ROW
BEGIN
    -- 如果状态发生变化，记录日志
    IF OLD.status != NEW.status THEN
        INSERT INTO club_audit_log(club_id, old_status, new_status)
        VALUES (NEW.club_id, OLD.status, NEW.status);
    END IF;
END$$

-- ========================================
-- 触发器8: 防止修改已支付的缴费记录
-- 功能: 已支付的费用不允许修改金额
-- 时机: 更新支付记录时
-- ========================================
DROP TRIGGER IF EXISTS trg_prevent_modify_paid_amount$$
CREATE TRIGGER trg_prevent_modify_paid_amount
BEFORE UPDATE ON payments
FOR EACH ROW
BEGIN
    -- 如果状态是已支付，不允许修改金额
    IF OLD.status = 'paid' AND NEW.amount != OLD.amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '已支付的费用不允许修改金额';
    END IF;
END$$

DELIMITER ;

-- ========================================
-- 触发器测试
-- ========================================

-- 测试1: 测试社长唯一性（应该失败）
-- INSERT INTO memberships(user_id, club_id, status, role) 
-- VALUES (7, 1, 'active', 'president');

-- 测试2: 测试活动人数限制
-- 先查看某个有人数限制的活动
SELECT activity_id, title, max_participants, 
       (SELECT COUNT(*) FROM registrations WHERE activity_id = a.activity_id AND status = 'registered') AS current_count
FROM activities a
WHERE max_participants IS NOT NULL
LIMIT 1;

-- 测试3: 测试时间逻辑（应该失败）
-- INSERT INTO activities(club_id, title, start_time, end_time, status)
-- VALUES (1, '测试活动', '2026-02-01 14:00:00', '2026-02-01 12:00:00', 'upcoming');

-- 测试4: 查看社团状态变更日志
SELECT * FROM club_audit_log;

-- 测试5: 测试社团状态变更触发器
UPDATE clubs SET status = 'active' WHERE club_id = 1 AND status != 'active';
SELECT * FROM club_audit_log WHERE club_id = 1;

-- 查看所有触发器
SHOW TRIGGERS;

-- 查看特定表的触发器
SELECT 
    TRIGGER_NAME AS '触发器名称',
    EVENT_MANIPULATION AS '事件类型',
    EVENT_OBJECT_TABLE AS '目标表',
    ACTION_TIMING AS '触发时机',
    ACTION_STATEMENT AS '执行语句'
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'club_management_system'
ORDER BY EVENT_OBJECT_TABLE, EVENT_MANIPULATION, ACTION_TIMING;
