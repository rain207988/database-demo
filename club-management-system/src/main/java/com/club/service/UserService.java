package com.club.service;

import com.club.dto.LoginDTO;
import com.club.entity.User;
import com.club.vo.UserVO;

/**
 * 用户Service接口
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
public interface UserService {

    /**
     * 用户登录
     * 
     * @param loginDTO 登录信息
     * @return 用户信息（含Token）
     */
    UserVO login(LoginDTO loginDTO);

    /**
     * 根据ID查询用户
     * 
     * @param userId 用户ID
     * @return 用户信息
     */
    User getUserById(Integer userId);

    /**
     * 更新用户信息
     * 
     * @param user 用户信息
     * @return 是否成功
     */
    boolean updateUser(User user);

    /**
     * 获取所有用户列表
     * 
     * @return 用户列表
     */
    java.util.List<User> getAllUsers();
}
