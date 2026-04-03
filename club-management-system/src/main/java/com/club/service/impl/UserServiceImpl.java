package com.club.service.impl;

import cn.hutool.crypto.digest.DigestUtil;
import com.club.dto.LoginDTO;
import com.club.entity.User;
import com.club.mapper.UserMapper;
import com.club.service.UserService;
import com.club.vo.UserVO;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;

/**
 * 用户Service实现类
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@Service
public class UserServiceImpl implements UserService {

    @Resource
    private UserMapper userMapper;

    @Override
    public UserVO login(LoginDTO loginDTO) {
        // 根据学号查询用户
        User user = userMapper.selectByStudentId(loginDTO.getStudentId());

        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 验证密码（MD5加密）
        String encryptedPassword = DigestUtil.md5Hex(loginDTO.getPassword());
        if (!user.getPassword().equals(encryptedPassword)) {
            throw new RuntimeException("密码错误");
        }

        // 转换为VO
        UserVO userVO = new UserVO();
        BeanUtils.copyProperties(user, userVO);

        // 生成Token（简化版，实际应使用JWT）
        String token = "Bearer_" + user.getUserId() + "_" + System.currentTimeMillis();
        userVO.setToken(token);

        return userVO;
    }

    @Override
    public User getUserById(Integer userId) {
        return userMapper.selectById(userId);
    }

    @Override
    public boolean updateUser(User user) {
        return userMapper.updateById(user) > 0;
    }

    @Override
    public java.util.List<User> getAllUsers() {
        return userMapper.selectList(null);
    }
}
