-- ========================================
-- 社团管理系统查询验证脚本
-- File: 07_query_tests.sql
-- 用途: 验证数据库功能的各种查询测试
-- ========================================

USE club_management_system;

-- ========================================
-- 1. 基本CRUD操作测试
-- ========================================

-- 1.1 查询所有活跃社团
SELECT 
    club_id AS '社团ID',
    club_name AS '社团名称',
    description AS '简介',
    status AS '状态'
FROM clubs
WHERE status = 'active'
ORDER BY club_name;

-- 1.2 查询某个社团的所有成员
SELECT 
    u.student_id AS '学号',
    u.real_name AS '姓名',
    m.role AS '角色',
    m.join_date AS '加入日期',
    m.status AS '状态'
FROM memberships m
JOIN users u ON m.user_id = u.user_id
WHERE m.club_id = 1 AND m.status = 'active'
ORDER BY m.join_date;

-- 1.3 查询近期活动（未来30天内）
SELECT 
    a.activity_id AS '活动ID',
    c.club_name AS '社团',
    a.title AS '活动标题',
    a.start_time AS '开始时间',
    a.location AS '地点',
    a.fee AS '费用',
    a.max_participants AS '人数限制'
FROM activities a
JOIN clubs c ON a.club_id = c.club_id
WHERE a.status = 'upcoming' 
  AND a.start_time BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL 30 DAY)
ORDER BY a.start_time;

-- 1.4 查询某个用户的所有报名记录
SELECT 
    c.club_name AS '社团',
    a.title AS '活动名称',
    a.start_time AS '活动时间',
    r.registration_time AS '报名时间',
    r.status AS '状态',
    a.fee AS '费用',
    CASE WHEN p.status = 'paid' THEN '已支付' 
         WHEN p.status = 'pending' THEN '待支付'
         ELSE '无需支付' END AS '支付状态'
FROM registrations r
JOIN activities a ON r.activity_id = a.activity_id
JOIN clubs c ON a.club_id = c.club_id
LEFT JOIN payments p ON r.user_id = p.user_id AND r.activity_id = p.activity_id
WHERE r.user_id = 7
ORDER BY r.registration_time DESC;

-- ========================================
-- 2. 聚合查询测试
-- ========================================

-- 2.1 统计各社团的成员数量
SELECT 
    c.club_name AS '社团名称',
    COUNT(CASE WHEN m.status = 'active' THEN 1 END) AS '活跃成员数',
    COUNT(CASE WHEN m.status = 'pending' THEN 1 END) AS '待审核数'
FROM clubs c
LEFT JOIN memberships m ON c.club_id = m.club_id
WHERE c.status = 'active'
GROUP BY c.club_id, c.club_name
ORDER BY COUNT(CASE WHEN m.status = 'active' THEN 1 END) DESC;

-- 2.2 统计各活动的报名和签到情况
SELECT 
    c.club_name AS '社团',
    a.title AS '活动名称',
    a.start_time AS '活动时间',
    COUNT(DISTINCT r.user_id) AS '报名人数',
    COUNT(DISTINCT att.user_id) AS '签到人数',
    ROUND(COUNT(DISTINCT att.user_id) * 100.0 / NULLIF(COUNT(DISTINCT r.user_id), 0), 2) AS '签到率%'
FROM activities a
JOIN clubs c ON a.club_id = c.club_id
LEFT JOIN registrations r ON a.activity_id = r.activity_id AND r.status IN ('registered', 'attended')
LEFT JOIN attendances att ON a.activity_id = att.activity_id
GROUP BY a.activity_id, c.club_name, a.title, a.start_time
HAVING COUNT(DISTINCT r.user_id) > 0
ORDER BY a.start_time DESC;

-- 2.3 统计各社团的收入情况
SELECT 
    c.club_name AS '社团名称',
    COUNT(DISTINCT a.activity_id) AS '收费活动数',
    COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount END), 0) AS '总收入',
    COALESCE(SUM(CASE WHEN p.status = 'pending' THEN p.amount END), 0) AS '待收金额'
FROM clubs c
LEFT JOIN activities a ON c.club_id = a.club_id AND a.fee > 0
LEFT JOIN payments p ON a.activity_id = p.activity_id
WHERE c.status = 'active'
GROUP BY c.club_id, c.club_name
ORDER BY SUM(CASE WHEN p.status = 'paid' THEN p.amount END) DESC;

-- 2.4 查询每个用户的活动参与度
SELECT 
    u.student_id AS '学号',
    u.real_name AS '姓名',
    COUNT(DISTINCT m.club_id) AS '加入社团数',
    COUNT(DISTINCT r.activity_id) AS '报名活动数',
    COUNT(DISTINCT att.activity_id) AS '参加活动数',
    ROUND(COUNT(DISTINCT att.activity_id) * 100.0 / NULLIF(COUNT(DISTINCT r.activity_id), 0), 2) AS '参与率%'
FROM users u
LEFT JOIN memberships m ON u.user_id = m.user_id AND m.status = 'active'
LEFT JOIN registrations r ON u.user_id = r.user_id AND r.status IN ('registered', 'attended')
LEFT JOIN attendances att ON u.user_id = att.user_id
WHERE u.role IN ('member', 'president')
GROUP BY u.user_id, u.student_id, u.real_name
HAVING COUNT(DISTINCT r.activity_id) > 0
ORDER BY COUNT(DISTINCT att.activity_id) DESC
LIMIT 10;

-- ========================================
-- 3. 连接查询测试
-- ========================================

-- 3.1 查询社团、社长、成员数综合信息
SELECT 
    c.club_name AS '社团名称',
    u.real_name AS '社长',
    u.phone AS '联系电话',
    c.founded_date AS '成立日期',
    COUNT(DISTINCT m.user_id) AS '成员数',
    COUNT(DISTINCT a.activity_id) AS '举办活动数'
FROM clubs c
JOIN users u ON c.president_id = u.user_id
LEFT JOIN memberships m ON c.club_id = m.club_id AND m.status = 'active'
LEFT JOIN activities a ON c.club_id = a.club_id
WHERE c.status = 'active'
GROUP BY c.club_id, c.club_name, u.real_name, u.phone, c.founded_date
ORDER BY c.club_name;

-- 3.2 查询活动详情（包含社团、报名、缴费信息）
SELECT 
    a.activity_id AS '活动ID',
    c.club_name AS '社团',
    a.title AS '活动标题',
    a.start_time AS '开始时间',
    a.location AS '地点',
    a.max_participants AS '人数上限',
    COUNT(DISTINCT r.user_id) AS '已报名',
    a.fee AS '费用',
    COALESCE(SUM(CASE WHEN p.status = 'paid' THEN 1 END), 0) AS '已缴费人数'
FROM activities a
JOIN clubs c ON a.club_id = c.club_id
LEFT JOIN registrations r ON a.activity_id = r.activity_id AND r.status = 'registered'
LEFT JOIN payments p ON a.activity_id = p.activity_id
WHERE a.status IN ('upcoming', 'ongoing')
GROUP BY a.activity_id, c.club_name, a.title, a.start_time, a.location, a.max_participants, a.fee
ORDER BY a.start_time;

-- ========================================
-- 4. 子查询测试
-- ========================================

-- 4.1 查询报名人数最多的活动
SELECT 
    c.club_name AS '社团',
    a.title AS '活动名称',
    a.start_time AS '活动时间',
    (SELECT COUNT(*) FROM registrations WHERE activity_id = a.activity_id AND status = 'registered') AS '报名人数'
FROM activities a
JOIN clubs c ON a.club_id = c.club_id
WHERE a.activity_id = (
    SELECT activity_id 
    FROM registrations 
    WHERE status = 'registered'
    GROUP BY activity_id 
    ORDER BY COUNT(*) DESC 
    LIMIT 1
);

-- 4.2 查询成员数超过平均值的社团
SELECT 
    c.club_name AS '社团名称',
    COUNT(m.user_id) AS '成员数'
FROM clubs c
LEFT JOIN memberships m ON c.club_id = m.club_id AND m.status = 'active'
WHERE c.status = 'active'
GROUP BY c.club_id, c.club_name
HAVING COUNT(m.user_id) > (
    SELECT AVG(member_count)
    FROM (
        SELECT COUNT(*) AS member_count
        FROM memberships
        WHERE status = 'active'
        GROUP BY club_id
    ) AS avg_members
)
ORDER BY COUNT(m.user_id) DESC;

-- 4.3 查询参加过所有社团活动的用户（除法运算）
SELECT DISTINCT
    u.student_id AS '学号',
    u.real_name AS '姓名'
FROM users u
WHERE NOT EXISTS (
    -- 找出用户加入的社团
    SELECT a.activity_id
    FROM activities a
    WHERE a.club_id IN (
        SELECT m.club_id 
        FROM memberships m 
        WHERE m.user_id = u.user_id AND m.status = 'active'
    )
    AND NOT EXISTS (
        -- 检查用户是否报名了该活动
        SELECT 1 
        FROM registrations r 
        WHERE r.user_id = u.user_id 
          AND r.activity_id = a.activity_id
    )
)
AND u.user_id IN (SELECT user_id FROM memberships WHERE status = 'active');

-- ========================================
-- 5. 复杂查询测试
-- ========================================

-- 5.1 查询各社团的活跃度排名
SELECT 
    @rank := @rank + 1 AS '排名',
    club_name AS '社团名称',
    member_count AS '成员数',
    activity_count AS '活动数',
    total_participants AS '总参与人次',
    activity_score AS '活跃度分数'
FROM (
    SELECT 
        c.club_name,
        COUNT(DISTINCT m.user_id) AS member_count,
        COUNT(DISTINCT a.activity_id) AS activity_count,
        COUNT(DISTINCT r.user_id) AS total_participants,
        (COUNT(DISTINCT m.user_id) * 0.3 + 
         COUNT(DISTINCT a.activity_id) * 0.4 + 
         COUNT(DISTINCT r.user_id) * 0.3) AS activity_score
    FROM clubs c
    LEFT JOIN memberships m ON c.club_id = m.club_id AND m.status = 'active'
    LEFT JOIN activities a ON c.club_id = a.club_id
    LEFT JOIN registrations r ON a.activity_id = r.activity_id AND r.status IN ('registered', 'attended')
    WHERE c.status = 'active'
    GROUP BY c.club_id, c.club_name
    ORDER BY activity_score DESC
) AS club_scores, (SELECT @rank := 0) AS r;

-- 5.2 查询每月活动统计
SELECT 
    DATE_FORMAT(start_time, '%Y-%m') AS '月份',
    COUNT(*) AS '活动总数',
    COUNT(DISTINCT club_id) AS '举办社团数',
    SUM(CASE WHEN status = 'finished' THEN 1 ELSE 0 END) AS '已完成',
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS '已取消'
FROM activities
WHERE start_time >= DATE_SUB(NOW(), INTERVAL 6 MONTH)
GROUP BY DATE_FORMAT(start_time, '%Y-%m')
ORDER BY DATE_FORMAT(start_time, '%Y-%m') DESC;

-- 5.3 查询用户缴费统计及欠费情况
SELECT 
    u.student_id AS '学号',
    u.real_name AS '姓名',
    COUNT(DISTINCT CASE WHEN p.status = 'paid' THEN p.payment_id END) AS '已支付笔数',
    COALESCE(SUM(CASE WHEN p.status = 'paid' THEN p.amount END), 0) AS '已支付金额',
    COUNT(DISTINCT CASE WHEN p.status = 'pending' THEN p.payment_id END) AS '待支付笔数',
    COALESCE(SUM(CASE WHEN p.status = 'pending' THEN p.amount END), 0) AS '待支付金额'
FROM users u
LEFT JOIN payments p ON u.user_id = p.user_id
WHERE u.role IN ('member', 'president')
GROUP BY u.user_id, u.student_id, u.real_name
HAVING COUNT(DISTINCT p.payment_id) > 0
ORDER BY SUM(CASE WHEN p.status = 'pending' THEN p.amount END) DESC;

-- ========================================
-- 6. 视图查询测试
-- ========================================

-- 6.1 使用社团成员视图
SELECT 
    club_name AS '社团',
    COUNT(*) AS '成员数'
FROM v_club_members
WHERE membership_status = 'active'
GROUP BY club_id, club_name
ORDER BY COUNT(*) DESC;

-- 6.2 使用活动报名详情视图
SELECT 
    activity_title AS '活动',
    COUNT(*) AS '报名人数',
    SUM(CASE WHEN is_checked_in = '是' THEN 1 ELSE 0 END) AS '已签到',
    SUM(CASE WHEN is_paid = '是' THEN 1 ELSE 0 END) AS '已缴费'
FROM v_activity_registrations
WHERE activity_status = 'upcoming'
GROUP BY activity_id, activity_title
ORDER BY COUNT(*) DESC;

-- 6.3 使用社团统计视图
SELECT * FROM v_club_statistics 
WHERE status = 'active'
ORDER BY member_count DESC;

-- 6.4 使用活动统计视图
SELECT * FROM v_activity_statistics
WHERE status = 'upcoming'
ORDER BY start_time;

-- ========================================
-- 7. 存储过程测试
-- ========================================

-- 7.1 测试社团统计存储过程
CALL sp_club_statistics(1);

-- 7.2 测试审批成员申请
-- CALL sp_approve_membership(15, 1);

-- 7.3 测试活动报名
-- CALL sp_register_activity(10, 1);

-- ========================================
-- 8. 数据完整性验证
-- ========================================

-- 8.1 检查孤立记录（没有对应用户的成员关系）
SELECT '孤立成员关系' AS 检查项, COUNT(*) AS 数量
FROM memberships m
LEFT JOIN users u ON m.user_id = u.user_id
WHERE u.user_id IS NULL

UNION ALL

-- 8.2 检查没有社长的活跃社团
SELECT '缺少社长的社团', COUNT(*)
FROM clubs c
LEFT JOIN users u ON c.president_id = u.user_id
WHERE c.status = 'active' AND u.user_id IS NULL

UNION ALL

-- 8.3 检查报名但未缴费的收费活动
SELECT '未缴费的报名', COUNT(*)
FROM registrations r
JOIN activities a ON r.activity_id = a.activity_id
LEFT JOIN payments p ON r.user_id = p.user_id AND r.activity_id = p.activity_id AND p.status = 'paid'
WHERE a.fee > 0 AND r.status = 'registered' AND p.payment_id IS NULL;

-- ========================================
-- 9. 性能测试查询
-- ========================================

-- 9.1 测试索引效果（使用EXPLAIN分析）
EXPLAIN SELECT * FROM users WHERE student_id = '2021001';
EXPLAIN SELECT * FROM clubs WHERE status = 'active';
EXPLAIN SELECT * FROM activities WHERE club_id = 1 ORDER BY start_time;

-- 9.2 测试复杂查询性能
EXPLAIN SELECT 
    c.club_name,
    COUNT(DISTINCT m.user_id) AS members,
    COUNT(DISTINCT a.activity_id) AS activities
FROM clubs c
LEFT JOIN memberships m ON c.club_id = m.club_id
LEFT JOIN activities a ON c.club_id = a.club_id
GROUP BY c.club_id, c.club_name;

-- ========================================
-- 10. 导出查询结果说明
-- ========================================
/*
将查询结果导出到文件（在命令行执行）：

-- 导出社团列表
SELECT * FROM clubs INTO OUTFILE '/tmp/clubs.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n';

-- 或使用mysqldump导出CSV
mysql -u root -p -e "SELECT * FROM clubs" club_management_system > clubs.txt
*/
