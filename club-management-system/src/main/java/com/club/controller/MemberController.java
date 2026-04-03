package com.club.controller;

import com.club.common.Result;
import com.club.service.MembershipService;
import com.club.vo.ClubDetailVO;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.util.List;

/**
 * 社员端Controller
 * 提供社员专用的操作接口
 * 
 * @author Database Design Team
 * @since 2026-01-26
 */
@RestController
@RequestMapping("/member")
public class MemberController {

    @Resource
    private MembershipService membershipService;

    @Resource
    private com.club.service.ActivityService activityService;

    /**
     * 获取用户加入的社团列表
     */
    @GetMapping("/clubs")
    public Result<List<ClubDetailVO>> getUserClubs(@RequestParam Integer userId) {
        try {
            List<ClubDetailVO> clubs = membershipService.getUserClubs(userId);
            return Result.success(clubs);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社团详情（含成员列表）
     */
    @GetMapping("/club/{clubId}")
    public Result<ClubDetailVO> getClubDetails(@PathVariable Integer clubId) {
        try {
            ClubDetailVO clubDetail = membershipService.getClubDetailsWithMembers(clubId);
            return Result.success(clubDetail);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取用户已报名的活动
     */
    @GetMapping("/activities")
    public Result<List<com.club.vo.ActivityVO>> getUserActivities(@RequestParam Integer userId) {
        try {
            List<com.club.vo.ActivityVO> activities = activityService.getUserRegisteredActivities(userId);
            return Result.success(activities);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
