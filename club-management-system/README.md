# 社团管理系统 - 数据库设计与实现

## 项目概述

本项目是一个完整的高校社团管理系统数据库设计，包含完整的需求分析、E-R图设计、SQL实现、视图、存储过程、触发器等数据库设计的各个阶段。

## 技术栈

- **数据库**: MySQL 8.0+
- **字符集**: UTF8MB4
- **存储引擎**: InnoDB

## 项目结构

```
club-management-system/
├── docs/                           # 文档目录
│   └── 数据库设计文档.md            # 完整的数据库设计文档
├── sql/                            # SQL脚本目录
│   ├── 01_schema.sql              # 数据库表结构创建脚本
│   ├── 02_test_data.sql           # 测试数据插入脚本
│   ├── 03_views.sql               # 视图定义脚本
│   ├── 04_procedures.sql          # 存储过程定义脚本
│   ├── 05_triggers.sql            # 触发器定义脚本
│   ├── 06_users_permissions.sql   # 用户和权限管理脚本
│   └── 07_query_tests.sql         # 查询测试脚本
└── README.md                       # 项目说明文档
```

## 数据库设计

### 核心数据表（7张）

1. **users** - 用户表：存储系统用户信息（学号、姓名、角色等）
2. **clubs** - 社团表：存储社团基本信息
3. **memberships** - 成员关系表：记录用户与社团的关系
4. **activities** - 活动表：存储社团活动信息
5. **registrations** - 活动报名表：记录活动报名信息
6. **attendances** - 签到记录表：记录活动签到
7. **payments** - 缴费记录表：记录活动费用支付

### 视图（6个）

1. **v_club_members** - 社团成员详情视图
2. **v_activity_registrations** - 活动报名详情视图
3. **v_club_statistics** - 社团统计信息视图
4. **v_activity_statistics** - 活动统计视图
5. **v_user_activities** - 用户活动参与情况视图
6. **v_president_pending_tasks** - 社长待办事项视图

### 存储过程（6个）

1. **sp_approve_membership** - 审批社团成员申请
2. **sp_cancel_activity** - 取消活动并退款
3. **sp_register_activity** - 活动报名（带验证）
4. **sp_club_statistics** - 社团数据统计
5. **sp_check_in** - 用户签到
6. **sp_pay_activity_fee** - 处理活动支付

### 触发器（8个）

1. **trg_check_club_president** - 检查社团社长唯一性
2. **trg_check_activity_capacity** - 检查活动报名人数限制
3. **trg_create_payment_record** - 自动创建支付记录
4. **trg_prevent_delete_club_with_members** - 防止删除有成员的社团
5. **trg_update_registration_after_checkin** - 签到后更新报名状态
6. **trg_validate_activity_time** - 验证活动时间逻辑
7. **trg_log_club_status_change** - 记录社团状态变更
8. **trg_prevent_modify_paid_amount** - 防止修改已支付金额

## 快速开始

### 1. 创建数据库

```bash
# 方法1: 使用MySQL命令行
mysql -u root -p < sql/01_schema.sql

# 方法2: 登录MySQL后执行
mysql -u root -p
source /path/to/sql/01_schema.sql
```

### 2. 插入测试数据

```bash
mysql -u root -p club_management_system < sql/02_test_data.sql
```

### 3. 创建视图

```bash
mysql -u root -p club_management_system < sql/03_views.sql
```

### 4. 创建存储过程

```bash
mysql -u root -p club_management_system < sql/04_procedures.sql
```

### 5. 创建触发器

```bash
mysql -u root -p club_management_system < sql/05_triggers.sql
```

### 6. 创建用户和权限

```bash
mysql -u root -p < sql/06_users_permissions.sql
```

### 7. 执行查询测试

```bash
mysql -u root -p club_management_system < sql/07_query_tests.sql
```

## 一键执行所有脚本

在Windows PowerShell中执行：

```powershell
# 设置MySQL路径（根据实际安装路径修改）
$mysqlPath = "mysql"
$password = "your_password"

# 按顺序执行所有脚本
Get-ChildItem -Path ".\sql" -Filter "*.sql" | Sort-Object Name | ForEach-Object {
    Write-Host "Executing: $($_.Name)"
    & $mysqlPath -u root -p$password < $_.FullName
}
```

或在Linux/Mac中执行：

```bash
#!/bin/bash
for file in sql/*.sql; do
    echo "Executing: $file"
    mysql -u root -p < "$file"
done
```

## 用户角色说明

系统定义了三种用户角色，具有不同的权限：

### 1. 管理员 (club_admin)
- 拥有所有权限
- 可以审核社团申请
- 可以管理系统设置
- 密码: Admin@123456

### 2. 社长 (club_president)
- 可以管理社团信息
- 可以发布和管理活动
- 可以审核成员申请
- 可以查看报名和缴费情况
- 密码: President@123

### 3. 普通社员 (club_member)
- 可以查询社团和活动
- 可以申请加入社团
- 可以报名活动
- 可以签到和缴费
- 密码: Member@123

## 核心功能

### 社员功能
- 浏览所有社团信息
- 申请加入社团
- 报名参加活动
- 活动签到
- 在线缴费

### 社长功能
- 管理社团信息
- 发布社团活动
- 审核成员申请
- 查看报名情况
- 管理活动签到

### 管理员功能
- 审核社团注册
- 系统数据管理
- 用户权限管理

## 数据库特性

### 完整性约束
- 主键约束
- 外键约束（级联删除）
- 唯一性约束
- 非空约束
- CHECK约束（枚举值、数值范围）

### 索引优化
- 主键索引
- 外键索引
- 唯一索引
- 复合索引
- 查询优化索引

### 事务支持
- InnoDB存储引擎
- ACID特性支持
- 存储过程中使用事务

## 测试数据说明

测试数据包括：
- 1个管理员
- 5个社长
- 10个普通社员
- 5个社团（计算机协会、摄影社、篮球社、英语角、动漫社）
- 11个活动
- 多条报名、签到、缴费记录

## 常用查询示例

### 查询所有活跃社团
```sql
SELECT * FROM clubs WHERE status = 'active';
```

### 查询某个社团的成员
```sql
SELECT * FROM v_club_members WHERE club_id = 1 AND membership_status = 'active';
```

### 查询近期活动
```sql
SELECT * FROM activities 
WHERE status = 'upcoming' 
  AND start_time > NOW()
ORDER BY start_time;
```

### 社团统计
```sql
CALL sp_club_statistics(1);
```

## 数据备份

### 备份整个数据库
```bash
mysqldump -u root -p club_management_system > backup.sql
```

### 仅备份结构
```bash
mysqldump -u root -p --no-data club_management_system > schema.sql
```

### 恢复数据库
```bash
mysql -u root -p club_management_system < backup.sql
```

## E-R图说明

完整的E-R图请参考 `docs/数据库设计文档.md`，包括：
- 局部E-R图（用户-社团子系统、活动管理子系统、签到缴费子系统）
- 全局E-R图（整体系统设计）

## 规范化说明

所有表均满足第三范式（3NF）：
- 第一范式（1NF）：所有字段都是原子值
- 第二范式（2NF）：非主属性完全依赖于主键
- 第三范式（3NF）：非主属性不传递依赖于主键

## 安全建议

1. **修改默认密码**：部署前务必修改所有默认密码
2. **限制远程访问**：生产环境中限制数据库远程访问
3. **定期备份**：设置自动备份策略
4. **权限最小化**：遵循最小权限原则
5. **启用审计**：记录敏感操作日志

## 性能优化

1. 所有外键字段都建立了索引
2. 常用查询字段建立了索引
3. 使用了视图简化复杂查询
4. 存储过程减少网络开销
5. 触发器自动维护数据一致性

## 问题排查

### 连接失败
```sql
-- 检查用户权限
SHOW GRANTS FOR 'club_admin'@'localhost';

-- 刷新权限
FLUSH PRIVILEGES;
```

### 外键约束错误
```sql
-- 查看外键约束
SELECT * FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'club_management_system';
```

### 触发器未生效
```sql
-- 查看所有触发器
SHOW TRIGGERS;

-- 查看特定表的触发器
SHOW TRIGGERS LIKE 'memberships';
```

## 开发团队

数据库设计课程项目

## 许可证

本项目仅用于教学目的

## 联系方式

如有问题，请联系开发团队
