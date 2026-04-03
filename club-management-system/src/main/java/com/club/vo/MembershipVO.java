package com.club.vo;

import lombok.Data;
import java.io.Serializable;
import java.time.LocalDate;

/**
 * 成员关系VO（包含用户信息）
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
public class MembershipVO implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 成员关系ID
     */
    private Integer membershipId;

    /**
     * 用户ID
     */
    private Integer userId;

    /**
     * 学号
     */
    private String studentId;

    /**
     * 真实姓名
     */
    private String realName;

    /**
     * 联系电话
     */
    private String phone;

    /**
     * 邮箱
     */
    private String email;

    /**
     * 社团ID
     */
    private Integer clubId;

    /**
     * 社团名称
     */
    private String clubName;

    /**
     * 加入日期
     */
    private LocalDate joinDate;

    /**
     * 状态
     */
    private String status;

    /**
     * 社团内角色
     */
    private String role;
}
