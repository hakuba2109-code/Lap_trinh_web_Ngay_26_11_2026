package vn.iotstar.service;

import vn.iotstar.entity.User;

public interface UserService {
    User register(User user);

    User login(String username, String password);

    boolean existsByUsername(String username);

    boolean existsByEmail(String email);
}