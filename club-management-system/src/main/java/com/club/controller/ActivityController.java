package com.club.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.club.common.Result;
import com.club.dto.ActivityDTO;
import com.club.service.ActivityService;
import com.club.vo.ActivityVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.util.List;

/**
 * 活动Controller
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@RestController
@RequestMapping("/activity")
public class ActivityController {

    @Resource
    private ActivityService activityService;

    /**
     * 创建活动
     */
    @PostMapping
    public Result createActivity(@Validated @RequestBody ActivityDTO activityDTO) {
        try {
            boolean success = activityService.createActivity(activityDTO);
            return success ? Result.success("创建成功") : Result.error("创建失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 更新活动
     */
    @PutMapping
    public Result updateActivity(@Validated @RequestBody ActivityDTO activityDTO) {
        try {
            boolean success = activityService.updateActivity(activityDTO);
            return success ? Result.success("更新成功") : Result.error("更新失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 删除活动
     */
    @DeleteMapping("/{activityId}")
    public Result deleteActivity(@PathVariable Integer activityId) {
        try {
            boolean success = activityService.deleteActivity(activityId);
            return success ? Result.success("删除成功") : Result.error("删除失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取活动详情
     */
    @GetMapping("/{activityId}")
    public Result<ActivityVO> getActivityDetail(@PathVariable Integer activityId, @RequestParam Integer userId) {
        try {
            ActivityVO activityVO = activityService.getActivityDetail(activityId, userId);
            return Result.success(activityVO);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取社团活动列表
     */
    @GetMapping("/club/{clubId}")
    public Result<List<ActivityVO>> getClubActivities(@PathVariable Integer clubId, @RequestParam Integer userId) {
        try {
            List<ActivityVO> activities = activityService.getClubActivities(clubId, userId);
            return Result.success(activities);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取即将开始的活动（分页）
     */
    @GetMapping("/upcoming")
    public Result<Page<ActivityVO>> getUpcomingActivities(
            @RequestParam Integer userId,
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize) {
        try {
            Page<ActivityVO> page = new Page<>(pageNum, pageSize);
            Page<ActivityVO> result = activityService.getUpcomingActivities(userId, page);
            return Result.success(result);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 报名参加活动
     */
    @PostMapping("/register")
    public Result registerActivity(@RequestParam Integer userId, @RequestParam Integer activityId) {
        try {
            boolean success = activityService.registerActivity(userId, activityId);
            return success ? Result.success("报名成功") : Result.error("报名失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 取消报名
     */
    @PostMapping("/cancel")
    public Result cancelRegistration(@RequestParam Integer userId, @RequestParam Integer activityId) {
        try {
            boolean success = activityService.cancelRegistration(userId, activityId);
            return success ? Result.success("取消成功") : Result.error("取消失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 活动签到
     */
    @PostMapping("/checkin")
    public Result checkIn(@RequestParam Integer userId, @RequestParam Integer activityId) {
        try {
            boolean success = activityService.checkIn(userId, activityId);
            return success ? Result.success("签到成功") : Result.error("签到失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
