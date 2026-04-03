package com.club.dto;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 社团申请DTO
 * 用于管理员审核社团时展示详细信息
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
public class ClubApplicationDTO {

    /**
     * 社团ID
     */
    private Integer clubId;

    /**
     * 社团名称
     */
    private String clubName;

    /**
     * 社团简介
     */
    private String description;

    /**
     * 社长ID
     */
    private Integer presidentId;

    /**
     * 社长姓名
     */
    private String presidentName;

    /**
     * 社长学号
     */
    private String presidentStudentId;

    /**
     * 社长联系电话
     */
    private String presidentPhone;

    /**
     * 社长邮箱
     */
    private String presidentEmail;

    /**
     * 成立日期
     */
    private LocalDate foundedDate;

    /**
     * 活动场地
     */
    private String location;

    /**
     * 联系方式
     */
    private String contact;

    /**
     * 状态
     */
    private String status;

    /**
     * 申请时间(创建时间)
     */
    private LocalDateTime createdAt;
}
