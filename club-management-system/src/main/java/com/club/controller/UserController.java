package com.club.controller;

import com.club.common.Result;
import com.club.dto.LoginDTO;
import com.club.service.UserService;
import com.club.vo.UserVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;

/**
 * 用户Controller
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@RestController
@RequestMapping("/user")
public class UserController {

    @Resource
    private UserService userService;

    /**
     * 用户登录
     */
    @PostMapping("/login")
    public Result<UserVO> login(@Validated @RequestBody LoginDTO loginDTO) {
        try {
            UserVO userVO = userService.login(loginDTO);
            return Result.success("登录成功", userVO);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取用户信息
     */
    @GetMapping("/{userId}")
    public Result getUserInfo(@PathVariable Integer userId) {
        try {
            return Result.success(userService.getUserById(userId));
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取所有用户列表（管理员）
     */
    @GetMapping("/all")
    public Result getAllUsers() {
        try {
            return Result.success(userService.getAllUsers());
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
