-- ========================================
-- 社团管理系统测试数据
-- File: 02_test_data.sql
-- ========================================

USE club_management_system;

-- ========================================
-- 1. 插入用户数据
-- ========================================
-- 密码统一为: password123 (实际应使用加密，这里简化处理)
INSERT INTO users (student_id, username, password, real_name, role, phone, email) VALUES
-- 管理员
('2020001', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '张管理', 'admin', '13800000001', 'admin@university.edu'),

-- 社长用户
('2020101', 'president1', 'e10adc3949ba59abbe56e057f20f883e', '李明', 'president', '13800000101', 'liming@university.edu'),
('2020102', 'president2', 'e10adc3949ba59abbe56e057f20f883e', '王芳', 'president', '13800000102', 'wangfang@university.edu'),
('2020103', 'president3', 'e10adc3949ba59abbe56e057f20f883e', '刘强', 'president', '13800000103', 'liuqiang@university.edu'),
('2020104', 'president4', 'e10adc3949ba59abbe56e057f20f883e', '陈红', 'president', '13800000104', 'chenhong@university.edu'),
('2020105', 'president5', 'e10adc3949ba59abbe56e057f20f883e', '赵云', 'president', '13800000105', 'zhaoyun@university.edu'),

-- 普通社员
('2021001', 'member1', 'e10adc3949ba59abbe56e057f20f883e', '孙小明', 'member', '13900000001', 'sunxm@university.edu'),
('2021002', 'member2', 'e10adc3949ba59abbe56e057f20f883e', '周小红', 'member', '13900000002', 'zhouxh@university.edu'),
('2021003', 'member3', 'e10adc3949ba59abbe56e057f20f883e', '吴小强', 'member', '13900000003', 'wuxq@university.edu'),
('2021004', 'member4', 'e10adc3949ba59abbe56e057f20f883e', '郑小丽', 'member', '13900000004', 'zhengxl@university.edu'),
('2021005', 'member5', 'e10adc3949ba59abbe56e057f20f883e', '钱小军', 'member', '13900000005', 'qianxj@university.edu'),
('2022001', 'member6', 'e10adc3949ba59abbe56e057f20f883e', '冯小雅', 'member', '13900000006', 'fengxy@university.edu'),
('2022002', 'member7', 'e10adc3949ba59abbe56e057f20f883e', '卫小龙', 'member', '13900000007', 'weixl@university.edu'),
('2022003', 'member8', 'e10adc3949ba59abbe56e057f20f883e', '蒋小燕', 'member', '13900000008', 'jiangxy@university.edu'),
('2022004', 'member9', 'e10adc3949ba59abbe56e057f20f883e', '沈小波', 'member', '13900000009', 'shenxb@university.edu'),
('2022005', 'member10', 'e10adc3949ba59abbe56e057f20f883e', '韩小梅', 'member', '13900000010', 'hanxm@university.edu');

-- ========================================
-- 2. 插入社团数据
-- ========================================
INSERT INTO clubs (club_name, description, president_id, founded_date, location, contact, status) VALUES
('计算机协会', '专注于计算机技术学习与交流，定期举办编程竞赛、技术讲座等活动', 2, '2020-09-01', '科技楼301', '13800000101', 'active'),
('摄影社', '用镜头记录美好瞬间，定期组织外拍活动和摄影展', 3, '2020-10-15', '艺术楼205', '13800000102', 'active'),
('篮球社', '篮球运动爱好者的聚集地，每周三次训练，不定期比赛', 4, '2020-09-10', '体育馆篮球场', '13800000103', 'active'),
('英语角', '提供英语口语交流平台，每周举办主题讨论活动', 5, '2020-11-01', '图书馆报告厅', '13800000104', 'active'),
('动漫社', '动漫文化交流与创作，定期举办cosplay活动和动漫展', 6, '2021-03-15', '学生活动中心', '13800000105', 'active');

-- ========================================
-- 3. 插入成员关系数据
-- ========================================
-- 社长自动成为社团成员
INSERT INTO memberships (user_id, club_id, join_date, status, role) VALUES
(2, 1, '2020-09-01', 'active', 'president'),
(3, 2, '2020-10-15', 'active', 'president'),
(4, 3, '2020-09-10', 'active', 'president'),
(5, 4, '2020-11-01', 'active', 'president'),
(6, 5, '2021-03-15', 'active', 'president');

-- 普通成员加入社团
INSERT INTO memberships (user_id, club_id, join_date, status, role) VALUES
-- 计算机协会成员
(7, 1, '2021-09-05', 'active', 'member'),
(8, 1, '2021-09-06', 'active', 'member'),
(9, 1, '2021-09-10', 'active', 'member'),
(10, 1, '2022-09-01', 'active', 'member'),

-- 摄影社成员
(11, 2, '2021-10-20', 'active', 'member'),
(12, 2, '2021-10-21', 'active', 'member'),
(13, 2, '2022-03-15', 'active', 'member'),

-- 篮球社成员
(14, 3, '2021-09-15', 'active', 'member'),
(15, 3, '2021-09-16', 'active', 'member'),
(16, 3, '2022-09-10', 'active', 'member'),
(7, 3, '2022-09-12', 'active', 'member'),

-- 英语角成员
(8, 4, '2021-11-05', 'active', 'member'),
(9, 4, '2021-11-06', 'active', 'member'),
(11, 4, '2022-03-20', 'active', 'member'),

-- 动漫社成员
(12, 5, '2021-03-20', 'active', 'member'),
(13, 5, '2021-03-22', 'active', 'member'),
(14, 5, '2022-09-15', 'active', 'member'),

-- 待审核的申请
(15, 1, '2026-01-20', 'pending', 'member'),
(16, 2, '2026-01-22', 'pending', 'member');

-- ========================================
-- 4. 插入活动数据
-- ========================================
INSERT INTO activities (club_id, title, description, start_time, end_time, location, max_participants, fee, status) VALUES
-- 计算机协会活动
(1, 'Python编程入门讲座', '面向零基础同学的Python编程入门课程', '2026-02-01 14:00:00', '2026-02-01 16:00:00', '科技楼301', 50, 0.00, 'upcoming'),
(1, '算法竞赛月赛', '本月算法竞赛，涵盖数据结构和算法题目', '2026-02-15 09:00:00', '2026-02-15 12:00:00', '机房A', 30, 10.00, 'upcoming'),
(1, 'Web开发实战工作坊', '学习HTML/CSS/JavaScript基础，完成小项目', '2026-01-15 14:00:00', '2026-01-15 17:00:00', '科技楼301', 40, 20.00, 'finished'),

-- 摄影社活动
(2, '校园风光摄影外拍', '春季校园摄影活动，捕捉美丽瞬间', '2026-03-10 08:00:00', '2026-03-10 12:00:00', '校园各处', 20, 0.00, 'upcoming'),
(2, '人像摄影技巧讲座', '专业摄影师讲解人像摄影构图与用光', '2026-02-20 19:00:00', '2026-02-20 21:00:00', '艺术楼205', 30, 15.00, 'upcoming'),

-- 篮球社活动
(3, '新生友谊赛', '新老成员篮球友谊赛', '2026-01-28 15:00:00', '2026-01-28 17:00:00', '体育馆篮球场', 20, 0.00, 'upcoming'),
(3, '校际篮球联赛', '与兄弟院校进行篮球比赛', '2026-03-15 14:00:00', '2026-03-15 17:00:00', '体育馆', 15, 30.00, 'upcoming'),

-- 英语角活动
(4, '英语口语角-旅游主题', '讨论旅游经历，练习英语口语', '2026-01-26 19:00:00', '2026-01-26 20:30:00', '图书馆报告厅', 40, 0.00, 'upcoming'),
(4, '英语电影赏析', '观看经典英文电影，讨论剧情和文化', '2026-02-10 19:00:00', '2026-02-10 21:30:00', '图书馆报告厅', 50, 5.00, 'upcoming'),

-- 动漫社活动
(5, 'Cosplay活动筹备会', '讨论下个月Cosplay活动的准备工作', '2026-01-30 18:00:00', '2026-01-30 20:00:00', '学生活动中心', 25, 0.00, 'upcoming'),
(5, '动漫展参观', '组团参观市区动漫展', '2026-03-20 09:00:00', '2026-03-20 18:00:00', '市会展中心', 30, 80.00, 'upcoming');

-- ========================================
-- 5. 插入活动报名数据
-- ========================================
INSERT INTO registrations (user_id, activity_id, registration_time, status) VALUES
-- Python讲座报名
(7, 1, '2026-01-20 10:00:00', 'registered'),
(8, 1, '2026-01-20 11:00:00', 'registered'),
(9, 1, '2026-01-20 12:00:00', 'registered'),
(10, 1, '2026-01-21 09:00:00', 'registered'),

-- 算法竞赛报名
(7, 2, '2026-01-22 10:00:00', 'registered'),
(9, 2, '2026-01-22 11:00:00', 'registered'),

-- Web工作坊报名(已结束)
(7, 3, '2026-01-10 10:00:00', 'attended'),
(8, 3, '2026-01-10 11:00:00', 'attended'),
(9, 3, '2026-01-10 12:00:00', 'cancelled'),

-- 摄影外拍报名
(11, 4, '2026-02-01 10:00:00', 'registered'),
(12, 4, '2026-02-01 11:00:00', 'registered'),
(13, 4, '2026-02-02 09:00:00', 'registered'),

-- 篮球友谊赛报名
(14, 6, '2026-01-25 10:00:00', 'registered'),
(15, 6, '2026-01-25 11:00:00', 'registered'),
(16, 6, '2026-01-25 12:00:00', 'registered'),
(7, 6, '2026-01-25 13:00:00', 'registered'),

-- 英语口语角报名
(8, 8, '2026-01-24 10:00:00', 'registered'),
(9, 8, '2026-01-24 11:00:00', 'registered'),
(11, 8, '2026-01-24 12:00:00', 'registered');

-- ========================================
-- 6. 插入签到记录数据
-- ========================================
INSERT INTO attendances (user_id, activity_id, check_in_time) VALUES
-- Web工作坊签到记录
(7, 3, '2026-01-15 13:55:00'),
(8, 3, '2026-01-15 14:02:00');

-- ========================================
-- 7. 插入缴费记录数据
-- ========================================
INSERT INTO payments (user_id, activity_id, amount, payment_time, status) VALUES
-- 算法竞赛缴费
(7, 2, 10.00, '2026-01-22 10:05:00', 'paid'),
(9, 2, 10.00, '2026-01-22 11:10:00', 'paid'),

-- Web工作坊缴费
(7, 3, 20.00, '2026-01-10 10:05:00', 'paid'),
(8, 3, 20.00, '2026-01-10 11:05:00', 'paid'),
(9, 3, 20.00, '2026-01-10 12:05:00', 'refunded'),

-- 人像摄影讲座缴费
(11, 5, 15.00, NULL, 'pending'),

-- 校际篮球联赛缴费
(14, 7, 30.00, '2026-01-25 10:05:00', 'paid');

-- ========================================
-- 数据验证查询
-- ========================================
-- 查看各表数据量
SELECT '用户总数' AS 统计项, COUNT(*) AS 数量 FROM users
UNION ALL
SELECT '社团总数', COUNT(*) FROM clubs
UNION ALL
SELECT '成员关系数', COUNT(*) FROM memberships
UNION ALL
SELECT '活动总数', COUNT(*) FROM activities
UNION ALL
SELECT '报名总数', COUNT(*) FROM registrations
UNION ALL
SELECT '签到总数', COUNT(*) FROM attendances
UNION ALL
SELECT '缴费记录数', COUNT(*) FROM payments;
