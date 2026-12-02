package com.jufe.campus.service;

import com.jufe.campus.dto.UserLoginDTO;
import com.jufe.campus.entity.User;

public interface UserService {

    /**
     * 微信登录
     * @param userLoginDTO
     * @return
     */
    User wxLogin(UserLoginDTO userLoginDTO);
}
