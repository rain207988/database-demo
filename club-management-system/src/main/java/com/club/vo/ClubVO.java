package com.club.vo;

import com.club.entity.Club;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 社团值对象（扩展）
 * 包含社长姓名和成员数统计
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ClubVO extends Club {

    /**
     * 社长姓名
     */
    private String presidentName;

    /**
     * 成员数量（status='active'的会员）
     */
    private Integer memberCount;
}
