package com.club.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.club.entity.Club;
import com.club.vo.ActivityVO;
import com.club.vo.ClubVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;
import java.util.Map;

/**
 * 社团Mapper接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Mapper
public interface ClubMapper extends BaseMapper<Club> {

    /**
     * 查询社团统计信息
     * 
     * @param clubId 社团ID
     * @return 统计信息Map
     */
    Map<String, Object> getClubStatistics(@Param("clubId") Integer clubId);

    /**
     * 查询所有活跃社团（含成员数）
     * 
     * @return 社团列表
     */
    List<Map<String, Object>> selectActiveClubsWithMemberCount();

    /**
     * 查询活跃社团（含社长姓名和成员数）
     * 
     * @return 社团列表
     */
    List<ClubVO> selectActiveClubsWithDetails();

    /**
     * 查询待审核社团列表（含社长详细信息）
     * 
     * @return 待审核社团申请列表
     */
    List<com.club.dto.ClubApplicationDTO> selectPendingClubs();
}
