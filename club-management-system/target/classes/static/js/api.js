/**
 * 社团管理系统 - API接口定义
 * 统一管理所有后端API接口
 */

const API_BASE_URL = 'http://localhost:8080';

const API = {
    // ==================== 用户相关接口 ====================
    user: {
        // 用户登录
        login: (data) => ({
            url: `${API_BASE_URL}/user/login`,
            method: 'POST',
            data: data
        }),

        // 获取用户信息
        getUserInfo: (userId) => ({
            url: `${API_BASE_URL}/user/${userId}`,
            method: 'GET'
        }),

        // 获取所有用户列表（管理员）
        getAllUsers: () => ({
            url: `${API_BASE_URL}/user/all`,
            method: 'GET'
        })
    },

    // ==================== 社团相关接口 ====================
    club: {
        // 获取所有活跃社团
        getActiveClubs: () => ({
            url: `${API_BASE_URL}/club/active`,
            method: 'GET'
        }),

        // 获取社团详情
        getClubDetail: (clubId) => ({
            url: `${API_BASE_URL}/club/${clubId}`,
            method: 'GET'
        }),

        // 创建社团
        createClub: (data) => ({
            url: `${API_BASE_URL}/club`,
            method: 'POST',
            data: data
        }),

        // 更新社团信息
        updateClub: (data) => ({
            url: `${API_BASE_URL}/club`,
            method: 'PUT',
            data: data
        }),

        // 申请加入社团
        applyToJoin: (userId, clubId) => ({
            url: `${API_BASE_URL}/club/apply?userId=${userId}&clubId=${clubId}`,
            method: 'POST'
        }),

        // 审批成员申请
        approveMembership: (membershipId, approved) => ({
            url: `${API_BASE_URL}/club/approve?membershipId=${membershipId}&approved=${approved}`,
            method: 'POST'
        }),

        // 获取社团成员列表
        getClubMembers: (clubId) => ({
            url: `${API_BASE_URL}/club/${clubId}/members`,
            method: 'GET'
        }),

        // 获取待审核申请列表
        getPendingApplications: (clubId) => ({
            url: `${API_BASE_URL}/club/${clubId}/pending`,
            method: 'GET'
        }),

        // 根据社长ID获取管理的社团
        getClubByPresidentId: (presidentId) => ({
            url: `${API_BASE_URL}/club/president/${presidentId}`,
            method: 'GET'
        }),

        // 获取社团统计信息
        getClubStats: (clubId) => ({
            url: `${API_BASE_URL}/club/${clubId}/stats`,
            method: 'GET'
        }),

        // 管理员：获取待审核社团列表
        getPendingClubs: () => ({
            url: `${API_BASE_URL}/club/pending`,
            method: 'GET'
        }),

        // 管理员：批准社团
        approveClub: (clubId, remark) => ({
            url: `${API_BASE_URL}/club/approve-club/${clubId}${remark ? '?remark=' + encodeURIComponent(remark) : ''}`,
            method: 'POST'
        }),

        // 管理员：拒绝社团
        rejectClub: (clubId, reason) => ({
            url: `${API_BASE_URL}/club/reject-club/${clubId}${reason ? '?reason=' + encodeURIComponent(reason) : ''}`,
            method: 'POST'
        })
    },

    // ==================== 活动相关接口 ====================
    activity: {
        // 创建活动
        createActivity: (data) => ({
            url: `${API_BASE_URL}/activity`,
            method: 'POST',
            data: data
        }),

        // 更新活动
        updateActivity: (data) => ({
            url: `${API_BASE_URL}/activity`,
            method: 'PUT',
            data: data
        }),

        // 删除活动
        deleteActivity: (activityId) => ({
            url: `${API_BASE_URL}/activity/${activityId}`,
            method: 'DELETE'
        }),

        // 获取活动详情
        getActivityDetail: (activityId, userId) => ({
            url: `${API_BASE_URL}/activity/${activityId}?userId=${userId}`,
            method: 'GET'
        }),

        // 获取社团活动列表
        getClubActivities: (clubId, userId) => ({
            url: `${API_BASE_URL}/activity/club/${clubId}?userId=${userId}`,
            method: 'GET'
        }),

        // 获取即将开始的活动（分页）
        getUpcomingActivities: (userId, pageNum = 1, pageSize = 10) => ({
            url: `${API_BASE_URL}/activity/upcoming?userId=${userId}&pageNum=${pageNum}&pageSize=${pageSize}`,
            method: 'GET'
        }),

        // 报名参加活动
        registerActivity: (userId, activityId) => ({
            url: `${API_BASE_URL}/activity/register?userId=${userId}&activityId=${activityId}`,
            method: 'POST'
        }),

        // 取消报名
        cancelRegistration: (userId, activityId) => ({
            url: `${API_BASE_URL}/activity/cancel?userId=${userId}&activityId=${activityId}`,
            method: 'POST'
        }),

        // 活动签到
        checkIn: (userId, activityId) => ({
            url: `${API_BASE_URL}/activity/checkin?userId=${userId}&activityId=${activityId}`,
            method: 'POST'
        })
    },

    // ==================== 数据备份相关接口 ====================
    backup: {
        // 创建备份
        createBackup: (description) => ({
            url: `${API_BASE_URL}/backup/create${description ? '?description=' + encodeURIComponent(description) : ''}`,
            method: 'POST'
        }),

        // 获取备份列表
        getBackupList: () => ({
            url: `${API_BASE_URL}/backup/list`,
            method: 'GET'
        }),

        // 恢复备份
        restoreBackup: (backupId) => ({
            url: `${API_BASE_URL}/backup/restore/${backupId}`,
            method: 'POST'
        }),

        // 删除备份
        deleteBackup: (backupId) => ({
            url: `${API_BASE_URL}/backup/${backupId}`,
            method: 'DELETE'
        })
    },

    // ==================== 系统设置相关接口 ====================
    settings: {
        // 获取所有设置
        getAllSettings: () => ({
            url: `${API_BASE_URL}/settings`,
            method: 'GET'
        }),

        // 根据分类获取设置
        getSettingsByCategory: (category) => ({
            url: `${API_BASE_URL}/settings/category/${category}`,
            method: 'GET'
        }),

        // 更新设置
        updateSetting: (key, value) => ({
            url: `${API_BASE_URL}/settings/${key}?value=${encodeURIComponent(value)}`,
            method: 'PUT'
        }),

        // 批量更新设置
        batchUpdateSettings: (settings) => ({
            url: `${API_BASE_URL}/settings/batch`,
            method: 'PUT',
            data: settings
        })
    },

    // ==================== 社员专用接口 ====================
    member: {
        // 获取用户加入的社团列表
        getUserClubs: (userId) => ({
            url: `${API_BASE_URL}/member/clubs?userId=${userId}`,
            method: 'GET'
        }),

        // 获取用户已报名的活动
        getUserActivities: (userId) => ({
            url: `${API_BASE_URL}/member/activities?userId=${userId}`,
            method: 'GET'
        }),

        // 获取社团详情（含成员列表）
        getClubDetail: (clubId) => ({
            url: `${API_BASE_URL}/member/club/${clubId}`,
            method: 'GET'
        })
    },

    // ==================== 缴费相关接口 ====================
    payment: {
        // 创建缴费记录
        createPayment: (userId, activityId) => ({
            url: `${API_BASE_URL}/payment?userId=${userId}&activityId=${activityId}`,
            method: 'POST'
        }),

        // 完成支付
        completePayment: (paymentId) => ({
            url: `${API_BASE_URL}/payment/${paymentId}/complete`,
            method: 'PUT'
        }),

        // 获取缴费状态
        getPaymentStatus: (userId, activityId) => ({
            url: `${API_BASE_URL}/payment?userId=${userId}&activityId=${activityId}`,
            method: 'GET'
        }),

        // 获取用户的所有缴费记录
        getUserPayments: (userId) => ({
            url: `${API_BASE_URL}/payment/user/${userId}`,
            method: 'GET'
        })
    }
};
