-- ========================================
-- 社团管理系统视图定义
-- File: 03_views.sql
-- ========================================

USE club_management_system;

-- ========================================
-- 视图1: 社团成员详情视图
-- 用途: 查询社团成员的详细信息（包括用户和社团信息）
-- ========================================
CREATE OR REPLACE VIEW v_club_members AS
SELECT 
    m.membership_id,
    m.club_id,
    c.club_name,
    c.status AS club_status,
    m.user_id,
    u.student_id,
    u.real_name,
    u.phone,
    u.email,
    m.join_date,
    m.status AS membership_status,
    m.role AS club_role
FROM memberships m
JOIN users u ON m.user_id = u.user_id
JOIN clubs c ON m.club_id = c.club_id;

-- 测试视图
SELECT * FROM v_club_members WHERE club_id = 1;

-- ========================================
-- 视图2: 活动报名详情视图
-- 用途: 查询活动报名的详细信息
-- ========================================
CREATE OR REPLACE VIEW v_activity_registrations AS
SELECT 
    r.registration_id,
    r.activity_id,
    a.title AS activity_title,
    a.start_time,
    a.location,
    a.fee,
    a.status AS activity_status,
    r.user_id,
    u.student_id,
    u.real_name,
    u.phone,
    r.registration_time,
    r.status AS registration_status,
    c.club_id,
    c.club_name,
    -- 是否已签到
    CASE WHEN att.attendance_id IS NOT NULL THEN '是' ELSE '否' END AS is_checked_in,
    -- 是否已缴费
    CASE WHEN p.payment_id IS NOT NULL AND p.status = 'paid' THEN '是' ELSE '否' END AS is_paid
FROM registrations r
JOIN users u ON r.user_id = u.user_id
JOIN activities a ON r.activity_id = a.activity_id
JOIN clubs c ON a.club_id = c.club_id
LEFT JOIN attendances att ON r.user_id = att.user_id AND r.activity_id = att.activity_id
LEFT JOIN payments p ON r.user_id = p.user_id AND r.activity_id = p.activity_id;

-- 测试视图
SELECT * FROM v_activity_registrations WHERE activity_id = 1;

-- ========================================
-- 视图3: 社团统计信息视图
-- 用途: 统计每个社团的成员数、活动数等信息
-- ========================================
CREATE OR REPLACE VIEW v_club_statistics AS
SELECT 
    c.club_id,
    c.club_name,
    c.status,
    p.real_name AS president_name,
    p.phone AS president_phone,
    c.founded_date,
    c.location,
    -- 成员总数
    COUNT(DISTINCT CASE WHEN m.status = 'active' THEN m.user_id END) AS member_count,
    -- 待审核申请数
    COUNT(DISTINCT CASE WHEN m.status = 'pending' THEN m.membership_id END) AS pending_applications,
    -- 活动总数
    COUNT(DISTINCT a.activity_id) AS total_activities,
    -- 进行中的活动数
    COUNT(DISTINCT CASE WHEN a.status IN ('upcoming', 'ongoing') THEN a.activity_id END) AS active_activities,
    -- 最近活动时间
    MAX(a.start_time) AS latest_activity_time
FROM clubs c
LEFT JOIN users p ON c.president_id = p.user_id
LEFT JOIN memberships m ON c.club_id = m.club_id
LEFT JOIN activities a ON c.club_id = a.club_id
GROUP BY c.club_id, c.club_name, c.status, p.real_name, p.phone, c.founded_date, c.location;

-- 测试视图
SELECT * FROM v_club_statistics;

-- ========================================
-- 视图4: 活动统计视图
-- 用途: 统计每个活动的报名、签到、缴费情况
-- ========================================
CREATE OR REPLACE VIEW v_activity_statistics AS
SELECT 
    a.activity_id,
    a.title,
    a.club_id,
    c.club_name,
    a.start_time,
    a.end_time,
    a.location,
    a.max_participants,
    a.fee,
    a.status,
    -- 报名人数
    COUNT(DISTINCT r.user_id) AS registration_count,
    -- 已签到人数
    COUNT(DISTINCT att.user_id) AS attendance_count,
    -- 已缴费人数（收费活动）
    COUNT(DISTINCT CASE WHEN a.fee > 0 AND p.status = 'paid' THEN p.user_id END) AS paid_count,
    -- 待缴费人数（收费活动）
    COUNT(DISTINCT CASE WHEN a.fee > 0 AND (p.status IS NULL OR p.status = 'pending') AND r.status = 'registered' THEN r.user_id END) AS unpaid_count,
    -- 总收入
    COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount ELSE 0 END), 0) AS total_income,
    -- 是否已满员
    CASE 
        WHEN a.max_participants IS NOT NULL AND COUNT(DISTINCT r.user_id) >= a.max_participants THEN '是'
        ELSE '否'
    END AS is_full
FROM activities a
JOIN clubs c ON a.club_id = c.club_id
LEFT JOIN registrations r ON a.activity_id = r.activity_id AND r.status = 'registered'
LEFT JOIN attendances att ON a.activity_id = att.activity_id
LEFT JOIN payments p ON a.activity_id = p.activity_id
GROUP BY a.activity_id, a.title, a.club_id, c.club_name, a.start_time, a.end_time, 
         a.location, a.max_participants, a.fee, a.status;

-- 测试视图
SELECT * FROM v_activity_statistics;

-- ========================================
-- 视图5: 用户活动参与情况视图
-- 用途: 查看用户参加的所有社团和活动
-- ========================================
CREATE OR REPLACE VIEW v_user_activities AS
SELECT 
    u.user_id,
    u.student_id,
    u.real_name,
    -- 加入的社团数
    COUNT(DISTINCT m.club_id) AS joined_clubs_count,
    -- 报名的活动数
    COUNT(DISTINCT r.activity_id) AS registered_activities_count,
    -- 已参加的活动数（签到）
    COUNT(DISTINCT att.activity_id) AS attended_activities_count,
    -- 总缴费金额
    COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount ELSE 0 END), 0) AS total_paid_amount,
    -- 待缴费金额
    COALESCE(SUM(CASE WHEN p.status = 'pending' THEN p.amount ELSE 0 END), 0) AS pending_payment_amount
FROM users u
LEFT JOIN memberships m ON u.user_id = m.user_id AND m.status = 'active'
LEFT JOIN registrations r ON u.user_id = r.user_id AND r.status = 'registered'
LEFT JOIN attendances att ON u.user_id = att.user_id
LEFT JOIN payments p ON u.user_id = p.user_id
WHERE u.role IN ('member', 'president')
GROUP BY u.user_id, u.student_id, u.real_name;

-- 测试视图
SELECT * FROM v_user_activities;

-- ========================================
-- 视图6: 待办事项视图（针对社长）
-- 用途: 显示社长需要处理的待审核申请和待处理事项
-- ========================================
CREATE OR REPLACE VIEW v_president_pending_tasks AS
SELECT 
    c.president_id,
    c.club_id,
    c.club_name,
    '成员申请' AS task_type,
    m.membership_id AS task_id,
    CONCAT(u.real_name, '(', u.student_id, ')申请加入') AS task_description,
    m.join_date AS task_time
FROM clubs c
JOIN memberships m ON c.club_id = m.club_id
JOIN users u ON m.user_id = u.user_id
WHERE m.status = 'pending'

UNION ALL

SELECT 
    c.president_id,
    c.club_id,
    c.club_name,
    '即将开始的活动' AS task_type,
    a.activity_id AS task_id,
    CONCAT(a.title, ' - ', DATE_FORMAT(a.start_time, '%Y-%m-%d %H:%i')) AS task_description,
    a.start_time AS task_time
FROM clubs c
JOIN activities a ON c.club_id = a.club_id
WHERE a.status = 'upcoming' AND a.start_time > NOW()
ORDER BY task_time;

-- 测试视图（假设用户ID=2是社长）
SELECT * FROM v_president_pending_tasks WHERE president_id = 2;

-- ========================================
-- 显示所有视图
-- ========================================
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- ========================================
-- 视图使用说明
-- ========================================
/*
视图使用示例：

1. 查询某个社团的所有成员
   SELECT * FROM v_club_members WHERE club_id = 1 AND membership_status = 'active';

2. 查询某个活动的报名情况
   SELECT * FROM v_activity_registrations WHERE activity_id = 1;

3. 查看所有社团的统计信息
   SELECT * FROM v_club_statistics ORDER BY member_count DESC;

4. 查看某个活动的详细统计
   SELECT * FROM v_activity_statistics WHERE activity_id = 1;

5. 查看某个用户的参与情况
   SELECT * FROM v_user_activities WHERE user_id = 7;

6. 查看社长的待办事项
   SELECT * FROM v_president_pending_tasks WHERE president_id = 2;
*/
