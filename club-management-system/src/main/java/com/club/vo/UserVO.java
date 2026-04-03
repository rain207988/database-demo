package com.club.vo;

import lombok.Data;
import java.io.Serializable;

/**
 * 用户信息VO（不包含密码等敏感信息）
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
public class UserVO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    private Integer userId;

    /**
     * 学号
     */
    private String studentId;

    /**
     * 用户名
     */
    private String username;

    /**
     * 真实姓名
     */
    private String realName;

    /**
     * 角色
     */
    private String role;

    /**
     * 联系电话
     */
    private String phone;

    /**
     * 邮箱地址
     */
    private String email;

    /**
     * Token（登录时返回）
     */
    private String token;
}
