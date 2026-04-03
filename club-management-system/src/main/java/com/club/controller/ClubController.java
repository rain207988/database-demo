package com.club.controller;

import com.club.common.Result;
import com.club.entity.Club;
import com.club.service.ClubService;
import com.club.vo.ClubVO;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.util.List;
import java.util.Map;

/**
 * 社团Controller
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@RestController
@RequestMapping("/club")
public class ClubController {

    @Resource
    private ClubService clubService;

    /**
     * 获取所有活跃社团（含社长姓名和成员数）
     */
    @GetMapping("/active")
    public Result<List<ClubVO>> getActiveClubs() {
        try {
            List<ClubVO> clubs = clubService.getActiveClubs();
            return Result.success(clubs);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社团详情
     */
    @GetMapping("/{clubId}")
    public Result<Club> getClubDetail(@PathVariable Integer clubId) {
        try {
            Club club = clubService.getClubById(clubId);
            return Result.success(club);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 创建社团
     */
    @PostMapping
    public Result createClub(@RequestBody Club club) {
        try {
            boolean success = clubService.createClub(club);
            return success ? Result.success("创建成功") : Result.error("创建失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新社团信息
     */
    @PutMapping
    public Result updateClub(@RequestBody Club club) {
        try {
            boolean success = clubService.updateClub(club);
            return success ? Result.success("更新成功") : Result.error("更新失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 申请加入社团
     */
    @PostMapping("/apply")
    public Result applyToJoin(@RequestParam Integer userId, @RequestParam Integer clubId) {
        try {
            boolean success = clubService.applyToJoin(userId, clubId);
            return success ? Result.success("申请成功，等待审核") : Result.error("申请失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 审批成员申请
     */
    @PostMapping("/approve")
    public Result approveMembership(@RequestParam Integer membershipId, @RequestParam Boolean approved) {
        try {
            boolean success = clubService.approveMembership(membershipId, approved);
            return success ? Result.success("审批成功") : Result.error("审批失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社团成员列表
     */
    @GetMapping("/{clubId}/members")
    public Result<List<Map<String, Object>>> getClubMembers(@PathVariable Integer clubId) {
        try {
            List<Map<String, Object>> members = clubService.getClubMembers(clubId);
            return Result.success(members);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取待审核申请列表
     */
    @GetMapping("/{clubId}/pending")
    public Result<List<Map<String, Object>>> getPendingApplications(@PathVariable Integer clubId) {
        try {
            List<Map<String, Object>> applications = clubService.getPendingApplications(clubId);
            return Result.success(applications);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社长管理的社团
     */
    @GetMapping("/president/{presidentId}")
    public Result<Club> getClubByPresidentId(@PathVariable Integer presidentId) {
        try {
            Club club = clubService.getClubByPresidentId(presidentId);
            return Result.success(club);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社团统计信息
     */
    @GetMapping("/{clubId}/stats")
    public Result<Map<String, Object>> getClubStatistics(@PathVariable Integer clubId) {
        try {
            Map<String, Object> stats = clubService.getClubStatistics(clubId);
            return Result.success(stats);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 管理员：获取所有待审核社团列表
     */
    @GetMapping("/pending")
    public Result<List<com.club.dto.ClubApplicationDTO>> getPendingClubs() {
        try {
            List<com.club.dto.ClubApplicationDTO> pendingClubs = clubService.getPendingClubs();
            return Result.success(pendingClubs);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 管理员：批准社团申请
     */
    @PostMapping("/approve-club/{clubId}")
    public Result approveClubApplication(@PathVariable Integer clubId, @RequestParam(required = false) String remark) {
        try {
            boolean success = clubService.approveClub(clubId, remark);
            return success ? Result.success("社团已批准") : Result.error("批准失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 管理员：拒绝社团申请
     */
    @PostMapping("/reject-club/{clubId}")
    public Result rejectClubApplication(@PathVariable Integer clubId, @RequestParam(required = false) String reason) {
        try {
            boolean success = clubService.rejectClub(clubId, reason);
            return success ? Result.success("社团已拒绝") : Result.error("拒绝失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
