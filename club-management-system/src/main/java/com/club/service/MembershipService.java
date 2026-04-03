package com.club.service;

import com.club.vo.ClubDetailVO;
import java.util.List;

/**
 * 成员关系Service接口
 * 处理社员端的成员相关业务
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
public interface MembershipService {

    /**
     * 获取用户加入的所有社团
     * 
     * @param userId 用户ID
     * @return 社团详情列表
     */
    List<ClubDetailVO> getUserClubs(Integer userId);

    /**
     * 获取社团详情（含成员列表）
     * 用于社员查看社团详细信息和成员名单
     * 
     * @param clubId 社团ID
     * @return 社团详情（含成员列表）
     */
    ClubDetailVO getClubDetailsWithMembers(Integer clubId);
}
