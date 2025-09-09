package com.myapp.jobapp.controller;

import com.myapp.jobapp.model.User;
import com.myapp.jobapp.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    private final UserService userService;

    // Constructor-based injection (better than @Autowired on field)
    public AuthController(UserService userService) {
        this.userService = userService;
    }

    // ---------------------- LANDING PAGE ----------------------
    @GetMapping("/")
    public String guestHome() {
        return "guesthome"; // guesthome.jsp
    }

    // ---------------------- SIGNUP ----------------------

    @GetMapping("/signup")
    public String signupPage(Model model) {
        model.addAttribute("user", new User());
        return "signup"; // signup.jsp
    }

    @PostMapping("/signup")
    public String signupUser(@ModelAttribute("user") User user, Model model) {
        try {
            userService.register(user);
            return "redirect:/login";
        } catch (Exception e) {
            model.addAttribute("error", "Signup failed: " + e.getMessage());
            return "signup";
        }
    }

    // ---------------------- LOGIN ----------------------

    @GetMapping("/login")
    public String loginPage() {
        return "login"; // login.jsp
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam("email") String email,
                            @RequestParam("password") String password,
                            HttpSession session,
                            Model model) {

        User user = userService.validateUser(email, password);

        if (user != null) {
            session.setAttribute("loggedUser", user);

            if ("admin".equalsIgnoreCase(user.getRole())) {
                return "redirect:/adminDashboard";
            } else {
                return "redirect:/userDashboard";
            }
        } else {
            model.addAttribute("error", "Invalid email or password");
            return "login";
        }
    }

    // ---------------------- DASHBOARDS ----------------------

    @GetMapping("/adminDashboard")
    public String adminDashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("user", loggedUser);
        return "adminDashboard"; // adminDashboard.jsp
    }

    @GetMapping("/userDashboard")
    public String userDashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("user", loggedUser);
        return "userDashboard"; // userDashboard.jsp
    }

    // ---------------------- LOGOUT ----------------------

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
