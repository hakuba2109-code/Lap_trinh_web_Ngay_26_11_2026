package vn.iotstar.service;

import java.util.Optional;
import org.springframework.data.domain.Page;
import vn.iotstar.entity.Category;

public interface CategoryService {
    Page<Category> findAll(int page, int size);

    Page<Category> searchByName(String keyword, int page, int size);

    Optional<Category> findById(Long id);

    Category save(Category category);

    void deleteById(Long id);

    boolean existsByName(String name);

    boolean existsByNameAndIdNot(String name, Long id);
}
