/**
 * 社团管理系统 - 通用工具库
 * 包含：API请求封装、本地存储、通知提示等
 */

// ==================== 本地存储管理 ====================
const Storage = {
    // 保存用户信息
    saveUser: (user) => {
        localStorage.setItem('currentUser', JSON.stringify(user));
    },

    // 获取当前用户
    getUser: () => {
        const user = localStorage.getItem('currentUser');
        return user ? JSON.parse(user) : null;
    },

    // 清除用户信息
    clearUser: () => {
        localStorage.removeItem('currentUser');
    },

    // 检查是否登录
    isLoggedIn: () => {
        return Storage.getUser() !== null;
    }
};

// ==================== API请求封装 ====================
const Http = {
    // 统一请求方法
    request: async (config) => {
        try {
            const options = {
                method: config.method || 'GET',
                headers: {
                    'Content-Type': 'application/json'
                }
            };

            // 如果有请求体数据
            if (config.data) {
                options.body = JSON.stringify(config.data);
            }

            // 发起请求
            const response = await fetch(config.url, options);
            const result = await response.json();

            return result;
        } catch (error) {
            console.error('请求错误:', error);
            return {
                code: 500,
                message: '网络错误，请稍后重试',
                data: null
            };
        }
    },

    // GET请求
    get: async (url) => {
        return await Http.request({ url, method: 'GET' });
    },

    // POST请求
    post: async (url, data) => {
        return await Http.request({ url, method: 'POST', data });
    },

    // PUT请求
    put: async (url, data) => {
        return await Http.request({ url, method: 'PUT', data });
    },

    // DELETE请求
    delete: async (url) => {
        return await Http.request({ url, method: 'DELETE' });
    }
};

// ==================== 通知提示 ====================
const Toast = {
    // 创建toast容器（如果不存在）
    init: () => {
        if (!document.getElementById('toast-container')) {
            const container = document.createElement('div');
            container.id = 'toast-container';
            container.className = 'toast-container';
            document.body.appendChild(container);
        }
    },

    // 显示toast
    show: (message, type = 'info') => {
        Toast.init();

        const toastId = 'toast-' + Date.now();
        const colors = {
            success: 'bg-success',
            error: 'bg-danger',
            warning: 'bg-warning',
            info: 'bg-info'
        };

        const toastHtml = `
            <div id="${toastId}" class="toast align-items-center text-white ${colors[type]} border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                        ${message}
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                </div>
            </div>
        `;

        const container = document.getElementById('toast-container');
        container.insertAdjacentHTML('beforeend', toastHtml);

        const toastElement = document.getElementById(toastId);
        const toast = new bootstrap.Toast(toastElement, { delay: 3000 });
        toast.show();

        // 自动移除
        toastElement.addEventListener('hidden.bs.toast', () => {
            toastElement.remove();
        });
    },

    // 快捷方法
    success: (message) => Toast.show(message, 'success'),
    error: (message) => Toast.show(message, 'error'),
    warning: (message) => Toast.show(message, 'warning'),
    info: (message) => Toast.show(message, 'info')
};

// ==================== 加载状态 ====================
const Loading = {
    // 显示加载动画
    show: () => {
        if (!document.getElementById('loading-overlay')) {
            const overlay = document.createElement('div');
            overlay.id = 'loading-overlay';
            overlay.className = 'loading-overlay';
            overlay.innerHTML = `
                <div class="spinner-border text-light" role="status" style="width: 3rem; height: 3rem;">
                    <span class="visually-hidden">加载中...</span>
                </div>
            `;
            document.body.appendChild(overlay);
        }
    },

    // 隐藏加载动画
    hide: () => {
        const overlay = document.getElementById('loading-overlay');
        if (overlay) {
            overlay.remove();
        }
    }
};

// ==================== 权限验证 ====================
const Auth = {
    // 检查登录状态
    checkLogin: () => {
        if (!Storage.isLoggedIn()) {
            window.location.href = 'login.html';
            return false;
        }
        return true;
    },

    // 检查角色权限
    checkRole: (requiredRole) => {
        const user = Storage.getUser();
        if (!user || user.role !== requiredRole) {
            Toast.error('权限不足');
            return false;
        }
        return true;
    },

    // 退出登录
    logout: () => {
        if (confirm('确定要退出登录吗？')) {
            Storage.clearUser();
            window.location.href = 'login.html';
        }
    }
};

// ==================== 日期时间格式化 ====================
const DateUtil = {
    // 格式化日期时间
    format: (dateString, format = 'YYYY-MM-DD HH:mm:ss') => {
        if (!dateString) return '-';

        const date = new Date(dateString);
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        const hour = String(date.getHours()).padStart(2, '0');
        const minute = String(date.getMinutes()).padStart(2, '0');
        const second = String(date.getSeconds()).padStart(2, '0');

        return format
            .replace('YYYY', year)
            .replace('MM', month)
            .replace('DD', day)
            .replace('HH', hour)
            .replace('mm', minute)
            .replace('ss', second);
    },

    // 格式化为日期
    formatDate: (dateString) => {
        return DateUtil.format(dateString, 'YYYY-MM-DD');
    },

    // 格式化为时间
    formatTime: (dateString) => {
        return DateUtil.format(dateString, 'HH:mm:ss');
    }
};

// ==================== 确认对话框 ====================
const Confirm = {
    // 显示确认框
    show: (message, onConfirm) => {
        if (confirm(message)) {
            onConfirm();
        }
    }
};

// ==================== 表单验证 ====================
const Validator = {
    // 验证非空
    required: (value, message = '此字段不能为空') => {
        if (!value || value.trim() === '') {
            Toast.error(message);
            return false;
        }
        return true;
    },

    // 验证邮箱
    email: (value) => {
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!regex.test(value)) {
            Toast.error('邮箱格式不正确');
            return false;
        }
        return true;
    },

    // 验证手机号
    phone: (value) => {
        const regex = /^1[3-9]\d{9}$/;
        if (!regex.test(value)) {
            Toast.error('手机号格式不正确');
            return false;
        }
        return true;
    }
};
