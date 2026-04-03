-- ========================================
-- 社团管理系统存储过程定义
-- File: 04_procedures.sql
-- ========================================

USE club_management_system;

DELIMITER $$

-- ========================================
-- 存储过程1: 审批社团成员申请
-- 功能: 社长审批用户加入社团的申请
-- 参数: 
--   p_membership_id: 成员关系ID
--   p_approved: 是否批准 (1-批准, 0-拒绝)
-- ========================================
DROP PROCEDURE IF EXISTS sp_approve_membership$$
CREATE PROCEDURE sp_approve_membership(
    IN p_membership_id INT,
    IN p_approved TINYINT
)
BEGIN
    DECLARE v_status VARCHAR(20);
    
    -- 参数验证
    IF p_approved = 1 THEN
        SET v_status = 'active';
    ELSE
        SET v_status = 'rejected';
    END IF;
    
    -- 更新成员状态
    UPDATE memberships 
    SET status = v_status
    WHERE membership_id = p_membership_id AND status = 'pending';
    
    -- 检查是否更新成功
    IF ROW_COUNT() > 0 THEN
        SELECT CONCAT('成员关系ID ', p_membership_id, ' 已', 
                     IF(p_approved = 1, '批准', '拒绝')) AS result;
    ELSE
        SELECT '更新失败：记录不存在或状态不是待审核' AS result;
    END IF;
END$$

-- ========================================
-- 存储过程2: 取消活动并退款
-- 功能: 取消活动，将所有已支付费用退款
-- 参数:
--   p_activity_id: 活动ID
-- ========================================
DROP PROCEDURE IF EXISTS sp_cancel_activity$$
CREATE PROCEDURE sp_cancel_activity(
    IN p_activity_id INT
)
BEGIN
    DECLARE v_activity_count INT;
    DECLARE v_refund_count INT;
    
    -- 开启事务
    START TRANSACTION;
    
    -- 检查活动是否存在且可取消
    SELECT COUNT(*) INTO v_activity_count
    FROM activities
    WHERE activity_id = p_activity_id 
      AND status IN ('upcoming', 'ongoing');
    
    IF v_activity_count = 0 THEN
        SELECT '活动不存在或已结束，无法取消' AS result;
        ROLLBACK;
    ELSE
        -- 更新活动状态为已取消
        UPDATE activities
        SET status = 'cancelled'
        WHERE activity_id = p_activity_id;
        
        -- 退还所有已支付的费用
        UPDATE payments
        SET status = 'refunded'
        WHERE activity_id = p_activity_id 
          AND status = 'paid';
        
        SET v_refund_count = ROW_COUNT();
        
        -- 取消所有报名
        UPDATE registrations
        SET status = 'cancelled'
        WHERE activity_id = p_activity_id 
          AND status = 'registered';
        
        COMMIT;
        
        SELECT CONCAT('活动已取消，共退款 ', v_refund_count, ' 笔') AS result;
    END IF;
END$$

-- ========================================
-- 存储过程3: 活动报名
-- 功能: 用户报名参加活动，自动检查人数限制
-- 参数:
--   p_user_id: 用户ID
--   p_activity_id: 活动ID
-- ========================================
DROP PROCEDURE IF EXISTS sp_register_activity$$
CREATE PROCEDURE sp_register_activity(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_max_participants INT;
    DECLARE v_current_count INT;
    DECLARE v_activity_status VARCHAR(20);
    DECLARE v_fee DECIMAL(10,2);
    DECLARE v_is_member TINYINT;
    DECLARE v_club_id INT;
    
    -- 获取活动信息
    SELECT max_participants, status, fee, club_id
    INTO v_max_participants, v_activity_status, v_fee, v_club_id
    FROM activities
    WHERE activity_id = p_activity_id;
    
    -- 检查活动是否存在
    IF v_activity_status IS NULL THEN
        SELECT '活动不存在' AS result, 0 AS success;
    -- 检查活动状态
    ELSEIF v_activity_status != 'upcoming' THEN
        SELECT '活动不在报名期，无法报名' AS result, 0 AS success;
    ELSE
        -- 检查是否是社团成员
        SELECT COUNT(*) INTO v_is_member
        FROM memberships
        WHERE user_id = p_user_id 
          AND club_id = v_club_id 
          AND status = 'active';
        
        IF v_is_member = 0 THEN
            SELECT '您不是该社团成员，无法报名' AS result, 0 AS success;
        ELSE
            -- 检查人数限制
            IF v_max_participants IS NOT NULL THEN
                SELECT COUNT(*) INTO v_current_count
                FROM registrations
                WHERE activity_id = p_activity_id 
                  AND status = 'registered';
                
                IF v_current_count >= v_max_participants THEN
                    SELECT '活动已满员，无法报名' AS result, 0 AS success;
                ELSE
                    -- 插入报名记录
                    INSERT INTO registrations(user_id, activity_id, status)
                    VALUES (p_user_id, p_activity_id, 'registered');
                    
                    -- 如果有费用，创建待支付记录
                    IF v_fee > 0 THEN
                        INSERT INTO payments(user_id, activity_id, amount, status)
                        VALUES (p_user_id, p_activity_id, v_fee, 'pending');
                        
                        SELECT CONCAT('报名成功！需支付费用: ¥', v_fee) AS result, 1 AS success;
                    ELSE
                        SELECT '报名成功！' AS result, 1 AS success;
                    END IF;
                END IF;
            ELSE
                -- 无人数限制，直接报名
                INSERT INTO registrations(user_id, activity_id, status)
                VALUES (p_user_id, p_activity_id, 'registered');
                
                IF v_fee > 0 THEN
                    INSERT INTO payments(user_id, activity_id, amount, status)
                    VALUES (p_user_id, p_activity_id, v_fee, 'pending');
                    
                    SELECT CONCAT('报名成功！需支付费用: ¥', v_fee) AS result, 1 AS success;
                ELSE
                    SELECT '报名成功！' AS result, 1 AS success;
                END IF;
            END IF;
        END IF;
    END IF;
END$$

-- ========================================
-- 存储过程4: 社团数据统计
-- 功能: 统计指定社团的完整数据
-- 参数:
--   p_club_id: 社团ID
-- ========================================
DROP PROCEDURE IF EXISTS sp_club_statistics$$
CREATE PROCEDURE sp_club_statistics(
    IN p_club_id INT
)
BEGIN
    -- 基本信息
    SELECT 
        c.club_name AS '社团名称',
        c.status AS '状态',
        u.real_name AS '社长',
        c.founded_date AS '成立日期',
        c.location AS '活动场地'
    FROM clubs c
    JOIN users u ON c.president_id = u.user_id
    WHERE c.club_id = p_club_id;
    
    -- 成员统计
    SELECT 
        COUNT(CASE WHEN status = 'active' THEN 1 END) AS '活跃成员数',
        COUNT(CASE WHEN status = 'pending' THEN 1 END) AS '待审核申请数',
        COUNT(CASE WHEN status = 'rejected' THEN 1 END) AS '已拒绝申请数',
        COUNT(CASE WHEN status = 'quit' THEN 1 END) AS '已退出成员数'
    FROM memberships
    WHERE club_id = p_club_id;
    
    -- 活动统计
    SELECT 
        COUNT(*) AS '总活动数',
        COUNT(CASE WHEN status = 'upcoming' THEN 1 END) AS '即将开始',
        COUNT(CASE WHEN status = 'ongoing' THEN 1 END) AS '进行中',
        COUNT(CASE WHEN status = 'finished' THEN 1 END) AS '已结束',
        COUNT(CASE WHEN status = 'cancelled' THEN 1 END) AS '已取消'
    FROM activities
    WHERE club_id = p_club_id;
    
    -- 财务统计
    SELECT 
        COALESCE(SUM(p.amount), 0) AS '总收入金额',
        COUNT(CASE WHEN p.status = 'paid' THEN 1 END) AS '已收费用笔数',
        COUNT(CASE WHEN p.status = 'pending' THEN 1 END) AS '待收费用笔数'
    FROM activities a
    LEFT JOIN payments p ON a.activity_id = p.activity_id AND p.status = 'paid'
    WHERE a.club_id = p_club_id;
END$$

-- ========================================
-- 存储过程5: 用户签到
-- 功能: 用户对已报名的活动进行签到
-- 参数:
--   p_user_id: 用户ID
--   p_activity_id: 活动ID
-- ========================================
DROP PROCEDURE IF EXISTS sp_check_in$$
CREATE PROCEDURE sp_check_in(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_is_registered TINYINT;
    DECLARE v_activity_status VARCHAR(20);
    
    -- 检查是否已报名
    SELECT COUNT(*) INTO v_is_registered
    FROM registrations
    WHERE user_id = p_user_id 
      AND activity_id = p_activity_id 
      AND status = 'registered';
    
    -- 检查活动状态
    SELECT status INTO v_activity_status
    FROM activities
    WHERE activity_id = p_activity_id;
    
    IF v_is_registered = 0 THEN
        SELECT '您未报名此活动，无法签到' AS result, 0 AS success;
    ELSEIF v_activity_status NOT IN ('upcoming', 'ongoing') THEN
        SELECT '活动未开始或已结束，无法签到' AS result, 0 AS success;
    ELSE
        -- 插入签到记录
        INSERT INTO attendances(user_id, activity_id)
        VALUES (p_user_id, p_activity_id)
        ON DUPLICATE KEY UPDATE check_in_time = CURRENT_TIMESTAMP;
        
        -- 更新报名状态为已参加
        UPDATE registrations
        SET status = 'attended'
        WHERE user_id = p_user_id AND activity_id = p_activity_id;
        
        SELECT '签到成功！' AS result, 1 AS success;
    END IF;
END$$

-- ========================================
-- 存储过程6: 处理活动支付
-- 功能: 用户支付活动费用
-- 参数:
--   p_user_id: 用户ID
--   p_activity_id: 活动ID
-- ========================================
DROP PROCEDURE IF EXISTS sp_pay_activity_fee$$
CREATE PROCEDURE sp_pay_activity_fee(
    IN p_user_id INT,
    IN p_activity_id INT
)
BEGIN
    DECLARE v_payment_count INT;
    
    -- 检查待支付记录是否存在
    SELECT COUNT(*) INTO v_payment_count
    FROM payments
    WHERE user_id = p_user_id 
      AND activity_id = p_activity_id 
      AND status = 'pending';
    
    IF v_payment_count = 0 THEN
        SELECT '没有待支付的费用' AS result, 0 AS success;
    ELSE
        -- 更新支付状态
        UPDATE payments
        SET status = 'paid', 
            payment_time = CURRENT_TIMESTAMP
        WHERE user_id = p_user_id 
          AND activity_id = p_activity_id 
          AND status = 'pending';
        
        SELECT '支付成功！' AS result, 1 AS success;
    END IF;
END$$

DELIMITER ;

-- ========================================
-- 存储过程测试
-- ========================================

-- 测试1: 批准成员申请
CALL sp_approve_membership(15, 1);
SELECT * FROM memberships WHERE membership_id = 15;

-- 测试2: 社团统计
CALL sp_club_statistics(1);

-- 测试3: 用户报名活动（假设用户10报名活动1）
-- 首先确保用户10是社团1的成员
-- CALL sp_register_activity(10, 1);

-- 测试4: 用户签到（假设用户7对活动1签到）
-- CALL sp_check_in(7, 1);

-- 测试5: 支付活动费用
-- CALL sp_pay_activity_fee(7, 2);

-- 查看所有存储过程
SHOW PROCEDURE STATUS WHERE Db = 'club_management_system';
