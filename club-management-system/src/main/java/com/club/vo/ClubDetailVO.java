package com.club.vo;

import lombok.Data;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

/**
 * 社团详情VO（包含成员列表）
 * 用于社员端查看社团详细信息
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Data
public class ClubDetailVO implements Serializable {

    private static final long serialVersionUID = 1L;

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
     * 成员数量
     */
    private Integer memberCount;

    /**
     * 成员列表
     */
    private List<MembershipVO> members;
}
