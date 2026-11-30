package vn.iotstar.controllers.admin;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.User;
import vn.iotstar.service.CategoryService;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    @Autowired
    private CategoryService categoryService;

    private User getAdminUser(HttpSession session) {
        Object obj = session.getAttribute("currentUser");
        if (obj instanceof User user && "ADMIN".equals(user.getRole())) {
            return user;
        }
        return null;
    }

    // --- DANH SÁCH + TÌM KIẾM + PHÂN TRANG ---
    @GetMapping("")
    public String list(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "5") int size,
            HttpSession session,
            ModelMap model) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }

        Page<Category> categories;
        if (keyword == null || keyword.isBlank()) {
            categories = categoryService.findAll(page - 1, size);
        } else {
            categories = categoryService.searchByName(keyword.trim(), page - 1, size);
        }

        model.addAttribute("categories", categories.getContent());
        model.addAttribute("currentPage", categories.getNumber() + 1);
        model.addAttribute("totalPages", categories.getTotalPages());
        model.addAttribute("totalItems", categories.getTotalElements());
        model.addAttribute("keyword", keyword);
        return "admin/category/list";
    }

    // --- FORM THÊM MỚI ---
    @GetMapping("/add")
    public String showAddForm(HttpSession session, ModelMap model) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        model.addAttribute("category", new Category());
        return "admin/category/form";
    }

    // --- FORM CHỈNH SỬA ---
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, HttpSession session, ModelMap model,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        Category category = categoryService.findById(id).orElse(null);
        if (category == null) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy danh mục!");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", category);
        return "admin/category/form";
    }

    // --- LƯU (THÊM MỚI / CẬP NHẬT) ---
    @PostMapping("/save")
    public String save(@ModelAttribute("category") Category category,
            HttpSession session,
            ModelMap model,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }

        if (category.getName() == null || category.getName().isBlank()) {
            model.addAttribute("error", "Tên danh mục không được để trống!");
            return "admin/category/form";
        }

        if (category.getId() == null) {
            if (categoryService.existsByName(category.getName().trim())) {
                model.addAttribute("error", "Tên danh mục đã tồn tại!");
                return "admin/category/form";
            }
        } else {
            if (categoryService.existsByNameAndIdNot(category.getName().trim(), category.getId())) {
                model.addAttribute("error", "Tên danh mục đã tồn tại!");
                return "admin/category/form";
            }
        }

        category.setName(category.getName().trim());
        categoryService.save(category);
        redirectAttributes.addFlashAttribute("message", "Lưu danh mục thành công!");
        return "redirect:/admin/categories";
    }

    // --- XÓA ---
    @PostMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        categoryService.deleteById(id);
        redirectAttributes.addFlashAttribute("message", "Xóa danh mục thành công!");
        return "redirect:/admin/categories";
    }
}
