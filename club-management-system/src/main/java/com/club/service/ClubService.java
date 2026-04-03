package com.club.service;

import com.club.entity.Club;
import com.club.vo.ClubVO;
import java.util.List;
import java.util.Map;

/**
 * 社团Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
public interface ClubService {

    /**
     * 获取所有活跃社团（含社长姓名和成员数）
     * 
     * @return 社团列表
     */
    List<ClubVO> getActiveClubs();

    /**
     * 根据ID查询社团
     * 
     * @param clubId 社团ID
     * @return 社团信息
     */
    Club getClubById(Integer clubId);

    /**
     * 创建社团
     * 
     * @param club 社团信息
     * @return 是否成功
     */
    boolean createClub(Club club);

    /**
     * 更新社团信息
     * 
     * @param club 社团信息
     * @return 是否成功
     */
    boolean updateClub(Club club);

    /**
     * 申请加入社团
     * 
     * @param userId 用户ID
     * @param clubId 社团ID
     * @return 是否成功
     */
    boolean applyToJoin(Integer userId, Integer clubId);

    /**
     * 审批成员申请
     * 
     * @param membershipId 成员关系ID
     * @param approved     是否批准
     * @return 是否成功
     */
    boolean approveMembership(Integer membershipId, Boolean approved);

    /**
     * 查询社团成员列表
     * 
     * @param clubId 社团ID
     * @return 成员列表
     */
    List<Map<String, Object>> getClubMembers(Integer clubId);

    /**
     * 查询待审核的成员申请
     * 
     * @param clubId 社团ID
     * @return 申请列表
     */
    List<Map<String, Object>> getPendingApplications(Integer clubId);

    /**
     * 根据社长ID查询其管理的社团
     * 
     * @param presidentId 社长用户ID
     * @return 社团信息
     */
    Club getClubByPresidentId(Integer presidentId);

    /**
     * 查询所有待审核的社团申请
     * 
     * @return 待审核社团列表
     */
    List<com.club.dto.ClubApplicationDTO> getPendingClubs();

    /**
     * 批准社团申请
     * 
     * @param clubId 社团ID
     * @param remark 备注信息
     * @return 是否成功
     */
    boolean approveClub(Integer clubId, String remark);

    /**
     * 拒绝社团申请
     * 
     * @param clubId 社团ID
     * @param reason 拒绝原因
     * @return 是否成功
     */
    boolean rejectClub(Integer clubId, String reason);

    /**
     * 获取社团统计信息
     * 
     * @param clubId 社团ID
     * @return 统计信息Map
     */
    Map<String, Object> getClubStatistics(Integer clubId);
}
