package com.club.service.impl;

import com.club.mapper.MembershipMapper;
import com.club.service.MembershipService;
import com.club.vo.ClubDetailVO;
import com.club.vo.MembershipVO;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.util.List;

/**
 * 成员关系Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@Service
public class MembershipServiceImpl implements MembershipService {

    @Resource
    private MembershipMapper membershipMapper;

    @Override
    public List<ClubDetailVO> getUserClubs(Integer userId) {
        return membershipMapper.selectUserClubsWithDetails(userId);
    }

    @Override
    public ClubDetailVO getClubDetailsWithMembers(Integer clubId) {
        // 获取社团基本信息
        ClubDetailVO clubDetail = membershipMapper.selectClubDetailsWithMembers(clubId);

        if (clubDetail != null) {
            // 获取社团成员列表
            List<MembershipVO> members = membershipMapper.selectClubMembersVO(clubId, "active");
            clubDetail.setMembers(members);
        }

        return clubDetail;
    }
}
