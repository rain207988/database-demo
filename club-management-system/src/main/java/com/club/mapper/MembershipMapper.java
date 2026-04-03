package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Membership;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;
import java.util.Map;

/**
 * 成员关系Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface MembershipMapper extends BaseMapper<Membership> {

    /**
     * 查询用户在某社团的成员关系
     * 
     * @param userId 用户ID
     * @param clubId 社团ID
     * @return 成员关系
     */
    Membership selectByUserAndClub(@Param("userId") Integer userId, @Param("clubId") Integer clubId);

    /**
     * 查询社团成员列表（含用户信息）
     * 
     * @param clubId 社团ID
     * @param status 状态筛选
     * @return 成员列表
     */
    List<Map<String, Object>> selectClubMembersWithUserInfo(@Param("clubId") Integer clubId,
            @Param("status") String status);

    /**
     * 查询用户加入的所有社团（含社团详情）
     * 
     * @param userId 用户ID
     * @return 社团详情列表
     */
    List<com.club.vo.ClubDetailVO> selectUserClubsWithDetails(@Param("userId") Integer userId);

    /**
     * 查询社团详情（含成员列表）
     * 
     * @param clubId 社团ID
     * @return 社团详情
     */
    com.club.vo.ClubDetailVO selectClubDetailsWithMembers(@Param("clubId") Integer clubId);

    /**
     * 查询社团成员列表（含用户信息返回VO）
     * 
     * @param clubId 社团ID
     * @param status 状态筛选
     * @return 成员VO列表
     */
    List<com.club.vo.MembershipVO> selectClubMembersVO(@Param("clubId") Integer clubId,
            @Param("status") String status);
}
