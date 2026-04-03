package com.club.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.club.entity.Club;
import com.club.entity.Membership;
import com.club.mapper.ClubMapper;
import com.club.mapper.MembershipMapper;
import com.club.service.ClubService;
import com.club.vo.ClubVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.Resource;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

/**
 * 社团Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Service
public class ClubServiceImpl implements ClubService {

    @Resource
    private ClubMapper clubMapper;

    @Resource
    private MembershipMapper membershipMapper;

    @Override
    public List<ClubVO> getActiveClubs() {
        return clubMapper.selectActiveClubsWithDetails();
    }

    @Override
    public Club getClubById(Integer clubId) {
        return clubMapper.selectById(clubId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean createClub(Club club) {
        club.setStatus("pending");
        club.setCreatedAt(LocalDateTime.now());
        return clubMapper.insert(club) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateClub(Club club) {
        return clubMapper.updateById(club) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean applyToJoin(Integer userId, Integer clubId) {
        // 检查是否已申请或已加入
        Membership existingMembership = membershipMapper.selectByUserAndClub(userId, clubId);
        if (existingMembership != null) {
            if ("active".equals(existingMembership.getStatus())) {
                throw new RuntimeException("您已是该社团成员");
            } else if ("pending".equals(existingMembership.getStatus())) {
                throw new RuntimeException("您的申请正在审核中");
            }
        }

        // 创建申请记录
        Membership membership = new Membership();
        membership.setUserId(userId);
        membership.setClubId(clubId);
        membership.setJoinDate(LocalDate.now());
        membership.setStatus("pending");
        membership.setRole("member");

        return membershipMapper.insert(membership) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean approveMembership(Integer membershipId, Boolean approved) {
        Membership membership = membershipMapper.selectById(membershipId);
        if (membership == null) {
            throw new RuntimeException("申请记录不存在");
        }

        if (!"pending".equals(membership.getStatus())) {
            throw new RuntimeException("该申请已处理");
        }

        membership.setStatus(approved ? "active" : "rejected");
        return membershipMapper.updateById(membership) > 0;
    }

    @Override
    public List<Map<String, Object>> getClubMembers(Integer clubId) {
        return membershipMapper.selectClubMembersWithUserInfo(clubId, "active");
    }

    @Override
    public List<Map<String, Object>> getPendingApplications(Integer clubId) {
        return membershipMapper.selectClubMembersWithUserInfo(clubId, "pending");
    }

    @Override
    public Club getClubByPresidentId(Integer presidentId) {
        QueryWrapper<Club> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("president_id", presidentId);
        return clubMapper.selectOne(queryWrapper);
    }

    @Override
    public Map<String, Object> getClubStatistics(Integer clubId) {
        return clubMapper.getClubStatistics(clubId);
    }

    @Override
    public List<com.club.dto.ClubApplicationDTO> getPendingClubs() {
        return clubMapper.selectPendingClubs();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean approveClub(Integer clubId, String remark) {
        Club club = clubMapper.selectById(clubId);
        if (club == null) {
            throw new RuntimeException("社团不存在");
        }

        if (!"pending".equals(club.getStatus())) {
            throw new RuntimeException("该社团已审核");
        }

        // 更新社团状态为活跃
        club.setStatus("active");
        clubMapper.updateById(club);

        // 自动将社长加入社团成员表
        Membership membership = membershipMapper.selectByUserAndClub(club.getPresidentId(), clubId);
        if (membership == null) {
            membership = new Membership();
            membership.setUserId(club.getPresidentId());
            membership.setClubId(clubId);
            membership.setJoinDate(LocalDate.now());
            membership.setStatus("active");
            membership.setRole("president");
            membershipMapper.insert(membership);
        } else {
            membership.setStatus("active");
            membership.setRole("president");
            membershipMapper.updateById(membership);
        }

        return true;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean rejectClub(Integer clubId, String reason) {
        Club club = clubMapper.selectById(clubId);
        if (club == null) {
            throw new RuntimeException("社团不存在");
        }

        if (!"pending".equals(club.getStatus())) {
            throw new RuntimeException("该社团已审核");
        }

        // 更新社团状态为停用（拒绝）
        club.setStatus("inactive");
        return clubMapper.updateById(club) > 0;
    }
}
