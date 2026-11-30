package vn.iotstar.controllers.admin;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.service.UserService;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserService userService;

    @Autowired
    private UserRepository userRepository;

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

        Page<User> users;
        if (keyword == null || keyword.isBlank()) {
            users = userService.findAll(page - 1, size);
        } else {
            users = userService.searchByKeyword(keyword.trim(), page - 1, size);
        }

        model.addAttribute("users", users.getContent());
        model.addAttribute("currentPage", users.getNumber() + 1);
        model.addAttribute("totalPages", users.getTotalPages());
        model.addAttribute("totalItems", users.getTotalElements());
        model.addAttribute("keyword", keyword);
        return "admin/user/list";
    }

    // --- FORM THÊM MỚI ---
    @GetMapping("/add")
    public String showAddForm(HttpSession session, ModelMap model) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        User user = new User();
        user.setRole("USER");
        model.addAttribute("user", user);
        model.addAttribute("isEdit", false);
        return "admin/user/form";
    }

    // --- FORM CHỈNH SỬA ---
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, HttpSession session, ModelMap model,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        User user = userService.findById(id).orElse(null);
        if (user == null) {
            redirectAttributes.addFlashAttribute("error", "Không tìm thấy người dùng!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", user);
        model.addAttribute("isEdit", true);
        return "admin/user/form";
    }

    // --- LƯU (THÊM MỚI) ---
    @PostMapping("/save")
    public String save(@ModelAttribute("user") User user,
            @RequestParam("password") String password,
            HttpSession session,
            ModelMap model,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        model.addAttribute("isEdit", false);

        if (user.getUsername() == null || user.getUsername().isBlank()
                || user.getFullname() == null || user.getFullname().isBlank()
                || user.getEmail() == null || user.getEmail().isBlank()) {
            model.addAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            return "admin/user/form";
        }
        if (password == null || password.isBlank()) {
            model.addAttribute("error", "Mật khẩu không được để trống!");
            return "admin/user/form";
        }
        if (userService.existsByUsername(user.getUsername().trim())) {
            model.addAttribute("error", "Tên đăng nhập đã tồn tại!");
            return "admin/user/form";
        }
        if (userService.existsByEmail(user.getEmail().trim())) {
            model.addAttribute("error", "Email này đã được sử dụng!");
            return "admin/user/form";
        }

        user.setUsername(user.getUsername().trim());
        user.setEmail(user.getEmail().trim());
        user.setPassword(password);
        if (user.getRole() == null || user.getRole().isBlank()) {
            user.setRole("USER");
        }
        userService.register(user);
        redirectAttributes.addFlashAttribute("message", "Thêm người dùng thành công!");
        return "redirect:/admin/users";
    }

    // --- CẬP NHẬT ---
    @PostMapping("/update/{id}")
    public String update(@PathVariable Long id,
            @ModelAttribute("user") User user,
            @RequestParam(value = "password", required = false) String password,
            HttpSession session,
            ModelMap model,
            RedirectAttributes redirectAttributes) {
        if (getAdminUser(session) == null) {
            return "redirect:/login";
        }
        model.addAttribute("isEdit", true);
        user.setId(id);

        if (user.getUsername() == null || user.getUsername().isBlank()
                || user.getFullname() == null || user.getFullname().isBlank()
                || user.getEmail() == null || user.getEmail().isBlank()) {
            model.addAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
            return "admin/user/form";
        }
        if (userRepository.existsByUsernameAndIdNot(user.getUsername().trim(), id)) {
            model.addAttribute("error", "Tên đăng nhập đã tồn tại!");
            return "admin/user/form";
        }
        if (userRepository.existsByEmailAndIdNot(user.getEmail().trim(), id)) {
            model.addAttribute("error", "Email này đã được sử dụng!");
            return "admin/user/form";
        }
        if (user.getRole() == null || user.getRole().isBlank()) {
            user.setRole("USER");
        }

        userService.update(user, password);
        redirectAttributes.addFlashAttribute("message", "Cập nhật người dùng thành công!");
        return "redirect:/admin/users";
    }

    // --- XÓA ---
    @PostMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session,
            RedirectAttributes redirectAttributes) {
        User admin = getAdminUser(session);
        if (admin == null) {
            return "redirect:/login";
        }
        if (admin.getId().equals(id)) {
            redirectAttributes.addFlashAttribute("error", "Bạn không thể tự xóa tài khoản của mình!");
            return "redirect:/admin/users";
        }
        userService.deleteById(id);
        redirectAttributes.addFlashAttribute("message", "Xóa người dùng thành công!");
        return "redirect:/admin/users";
    }
}
