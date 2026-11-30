package vn.iotstar.service;

import java.util.Optional;
import org.springframework.data.domain.Page;
import vn.iotstar.entity.User;

public interface UserService {
    User register(User user);

    User login(String username, String password);

    boolean existsByUsername(String username);

    boolean existsByEmail(String email);

    Page<User> findAll(int page, int size);

    Page<User> searchByKeyword(String keyword, int page, int size);

    Optional<User> findById(Long id);

    User update(User user, String newPassword);

    void deleteById(Long id);
}
