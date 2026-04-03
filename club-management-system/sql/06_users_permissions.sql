-- ========================================
-- 社团管理系统用户和权限管理
-- File: 06_users_permissions.sql
-- ========================================

USE club_management_system;

-- ========================================
-- 1. 创建数据库用户
-- ========================================

-- 创建管理员用户（拥有所有权限）
DROP USER IF EXISTS 'club_admin'@'localhost';
CREATE USER 'club_admin'@'localhost' IDENTIFIED BY 'Admin@123456';

-- 创建社长用户（拥有社团和活动管理权限）
DROP USER IF EXISTS 'club_president'@'localhost';
CREATE USER 'club_president'@'localhost' IDENTIFIED BY 'President@123';

-- 创建普通社员用户（只读权限+部分操作权限）
DROP USER IF EXISTS 'club_member'@'localhost';
CREATE USER 'club_member'@'localhost' IDENTIFIED BY 'Member@123';

-- ========================================
-- 2. 管理员权限分配
-- ========================================
-- 管理员拥有所有权限
GRANT ALL PRIVILEGES ON club_management_system.* TO 'club_admin'@'localhost';

-- 允许管理员创建和删除用户
GRANT CREATE USER ON *.* TO 'club_admin'@'localhost';

-- ========================================
-- 3. 社长权限分配
-- ========================================
-- 社长可以查询所有表
GRANT SELECT ON club_management_system.* TO 'club_president'@'localhost';

-- 社长可以管理社团信息
GRANT UPDATE ON club_management_system.clubs TO 'club_president'@'localhost';

-- 社长可以管理活动（增删改查）
GRANT SELECT, INSERT, UPDATE, DELETE ON club_management_system.activities TO 'club_president'@'localhost';

-- 社长可以管理成员关系（审批申请）
GRANT UPDATE ON club_management_system.memberships TO 'club_president'@'localhost';

-- 社长可以查看报名、签到、缴费信息
GRANT SELECT ON club_management_system.registrations TO 'club_president'@'localhost';
GRANT SELECT ON club_management_system.attendances TO 'club_president'@'localhost';
GRANT SELECT ON club_management_system.payments TO 'club_president'@'localhost';

-- 社长可以执行相关存储过程
GRANT EXECUTE ON PROCEDURE club_management_system.sp_approve_membership TO 'club_president'@'localhost';
GRANT EXECUTE ON PROCEDURE club_management_system.sp_cancel_activity TO 'club_president'@'localhost';
GRANT EXECUTE ON PROCEDURE club_management_system.sp_club_statistics TO 'club_president'@'localhost';

-- ========================================
-- 4. 普通社员权限分配
-- ========================================
-- 社员可以查询社团、活动信息（只读）
GRANT SELECT ON club_management_system.clubs TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.activities TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.users TO 'club_member'@'localhost';

-- 社员可以申请加入社团（插入成员关系）
GRANT INSERT ON club_management_system.memberships TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.memberships TO 'club_member'@'localhost';

-- 社员可以报名活动
GRANT INSERT, SELECT ON club_management_system.registrations TO 'club_member'@'localhost';
GRANT UPDATE(status) ON club_management_system.registrations TO 'club_member'@'localhost';

-- 社员可以签到
GRANT INSERT, SELECT ON club_management_system.attendances TO 'club_member'@'localhost';

-- 社员可以缴费
GRANT INSERT, SELECT, UPDATE ON club_management_system.payments TO 'club_member'@'localhost';

-- 社员可以执行相关存储过程
GRANT EXECUTE ON PROCEDURE club_management_system.sp_register_activity TO 'club_member'@'localhost';
GRANT EXECUTE ON PROCEDURE club_management_system.sp_check_in TO 'club_member'@'localhost';
GRANT EXECUTE ON PROCEDURE club_management_system.sp_pay_activity_fee TO 'club_member'@'localhost';

-- 社员可以查看相关视图
GRANT SELECT ON club_management_system.v_club_members TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.v_activity_registrations TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.v_club_statistics TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.v_activity_statistics TO 'club_member'@'localhost';
GRANT SELECT ON club_management_system.v_user_activities TO 'club_member'@'localhost';

-- ========================================
-- 5. 刷新权限
-- ========================================
FLUSH PRIVILEGES;

-- ========================================
-- 6. 查看用户权限
-- ========================================
-- 查看管理员权限
SHOW GRANTS FOR 'club_admin'@'localhost';

-- 查看社长权限
SHOW GRANTS FOR 'club_president'@'localhost';

-- 查看社员权限
SHOW GRANTS FOR 'club_member'@'localhost';

-- ========================================
-- 7. 权限测试说明
-- ========================================
/*
测试不同用户的权限：

1. 测试管理员权限
   mysql -u club_admin -p
   -- 应该可以执行所有操作

2. 测试社长权限
   mysql -u club_president -p
   USE club_management_system;
   -- 可以查询所有表
   SELECT * FROM clubs;
   -- 可以更新社团信息
   UPDATE clubs SET description = '新的描述' WHERE club_id = 1;
   -- 可以发布活动
   INSERT INTO activities(...) VALUES(...);
   -- 不能插入新用户（应该失败）
   INSERT INTO users(...) VALUES(...);

3. 测试社员权限
   mysql -u club_member -p
   USE club_management_system;
   -- 可以查询社团和活动
   SELECT * FROM clubs;
   SELECT * FROM activities;
   -- 可以申请加入社团
   INSERT INTO memberships(user_id, club_id) VALUES(7, 1);
   -- 可以报名活动
   CALL sp_register_activity(7, 1);
   -- 不能修改社团信息（应该失败）
   UPDATE clubs SET description = '测试' WHERE club_id = 1;
*/

-- ========================================
-- 8. 安全建议
-- ========================================
/*
生产环境安全建议：

1. 密码策略
   - 使用强密码
   - 定期更换密码
   - 使用密码策略插件

2. 网络访问控制
   - 限制远程访问
   - 使用防火墙
   - 配置SSL连接

3. 权限最小化原则
   - 只授予必要的权限
   - 定期审查权限
   - 及时回收不需要的权限

4. 审计日志
   - 启用审计日志
   - 定期审查日志
   - 监控异常操作

5. 数据备份
   - 定期备份数据
   - 测试恢复流程
   - 异地备份

示例密码策略设置：
SET GLOBAL validate_password.policy = STRONG;
SET GLOBAL validate_password.length = 12;
*/

-- ========================================
-- 9. 备份和恢复命令（在系统命令行执行）
-- ========================================
/*
数据库备份命令：
mysqldump -u club_admin -p club_management_system > backup_$(date +%Y%m%d).sql

仅备份表结构：
mysqldump -u club_admin -p --no-data club_management_system > schema_backup.sql

仅备份数据：
mysqldump -u club_admin -p --no-create-info club_management_system > data_backup.sql

恢复数据库：
mysql -u club_admin -p club_management_system < backup_20260125.sql
*/
