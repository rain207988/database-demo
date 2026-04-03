# 社团管理系统后端API文档

## 基本信息

- 基础URL: `http://localhost:8080/api`
- 响应格式: JSON
- 字符编码: UTF-8

## 统一响应格式

```json
{
  "code": 200,
  "message": "操作成功",
  "data": {}
}
```

## 用户相关接口

### 1. 用户登录

**接口**: `POST /user/login`

**请求参数**:
```json
{
  "studentId": "2021001",
  "password": "password123"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "登录成功",
  "data": {
    "userId": 7,
    "studentId": "2021001",
    "username": "member1",
    "realName": "孙小明",
    "role": "member",
    "phone": "13900000001",
    "email": "sunxm@university.edu",
    "token": "Bearer_7_1737823200000"
  }
}
```

### 2. 获取用户信息

**接口**: `GET /user/{userId}`

**路径参数**:
- `userId`: 用户ID

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "userId": 7,
    "studentId": "2021001",
    "username": "member1",
    "realName": "孙小明",
    "role": "member"
  }
}
```

## 社团相关接口

### 1. 获取所有活跃社团

**接口**: `GET /club/active`

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": [
    {
      "clubId": 1,
      "clubName": "计算机协会",
      "description": "专注于计算机技术学习与交流",
      "presidentId": 2,
      "foundedDate": "2020-09-01",
      "location": "科技楼301",
      "contact": "13800000101",
      "status": "active"
    }
  ]
}
```

### 2. 获取社团详情

**接口**: `GET /club/{clubId}`

### 3. 创建社团

**接口**: `POST /club`

**请求参数**:
```json
{
  "clubName": "新社团",
  "description": "社团简介",
  "presidentId": 2,
  "location": "活动场地",
  "contact": "联系方式"
}
```

### 4. 申请加入社团

**接口**: `POST /club/apply`

**请求参数**:
- `userId`: 用户ID
- `clubId`: 社团ID

### 5. 审批成员申请（社长）

**接口**: `POST /club/approve`

**请求参数**:
- `membershipId`: 成员关系ID
- `approved`: true/false

### 6. 获取社团成员列表

**接口**: `GET /club/{clubId}/members`

### 7. 获取待审核申请列表

**接口**: `GET /club/{clubId}/pending`

## 活动相关接口

### 1. 创建活动（社长）

**接口**: `POST /activity`

**请求参数**:
```json
{
  "clubId": 1,
  "title": "Python编程讲座",
  "description": "面向零基础同学",
  "startTime": "2026-02-01T14:00:00",
  "endTime": "2026-02-01T16:00:00",
  "location": "科技楼301",
  "maxParticipants": 50,
  "fee": 0.00
}
```

### 2. 更新活动

**接口**: `PUT /activity`

### 3. 删除活动

**接口**: `DELETE /activity/{activityId}`

### 4. 获取活动详情

**接口**: `GET /activity/{activityId}`

**请求参数**:
- `userId`: 当前用户ID（用于判断是否已报名）

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "activityId": 1,
    "clubId": 1,
    "clubName": "计算机协会",
    "title": "Python编程入门讲座",
    "description": "面向零基础同学的Python编程入门课程",
    "startTime": "2026-02-01T14:00:00",
    "endTime": "2026-02-01T16:00:00",
    "location": "科技楼301",
    "maxParticipants": 50,
    "fee": 0.00,
    "status": "upcoming",
    "registrationCount": 4,
    "attendanceCount": 0,
    "isFull": false,
    "isRegistered": true
  }
}
```

### 5. 获取社团活动列表

**接口**: `GET /activity/club/{clubId}`

**请求参数**:
- `userId`: 当前用户ID

### 6. 获取即将开始的活动（分页）

**接口**: `GET /activity/upcoming`

**请求参数**:
- `userId`: 当前用户ID
- `pageNum`: 页码（默认1）
- `pageSize`: 每页数量（默认10）

### 7. 报名参加活动

**接口**: `POST /activity/register`

**请求参数**:
- `userId`: 用户ID
- `activityId`: 活动ID

### 8. 取消报名

**接口**: `POST /activity/cancel`

**请求参数**:
- `userId`: 用户ID
- `activityId`: 活动ID

### 9. 活动签到

**接口**: `POST /activity/checkin`

**请求参数**:
- `userId`: 用户ID
- `activityId`: 活动ID

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 200 | 操作成功 |
| 400 | 参数错误 |
| 500 | 服务器错误 |

## 测试建议

1. 使用Postman或其他API测试工具
2. 先执行登录接口获取用户信息
3. 测试社团查询、申请加入等功能
4. 测试活动创建、报名、签到流程
