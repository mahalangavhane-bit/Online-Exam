
package com.onlineexam.controller;

import com.onlineexam.model.User;
import com.onlineexam.model.UserActivity;
import com.onlineexam.repository.UserActivityRepository;
import com.onlineexam.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class LoginController {
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private UserActivityRepository userActivityRepository;
            
    @GetMapping("/login")
    public String loginPage(@RequestParam(value = "error", required = false) String error,
                          @RequestParam(value = "logout", required = false) String logout,
                          HttpSession session, Model model) {
        
        // Check if admin is logged in - block student login page access
        User user = (User) session.getAttribute("user");
        if (user != null && "ADMIN".equals(user.getRole())) {
            System.out.println("ADMIN user found in session, redirecting to admin dashboard");
            return "redirect:/admin/dashboard"; // Redirect admin to admin dashboard
        }
        
        System.out.println("Login page accessed - no admin in session, showing login page");
        
        if (error != null) {
            model.addAttribute("errorMessage", "Invalid email or password!");
        }
        
        if (logout != null) {
            model.addAttribute("successMessage", "You have been logged out successfully.");
        }
        
        return "login";
    }
    
    // Note: Login processing is handled by Spring Security
    // This method should not be called if Spring Security is configured correctly
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session,
                        Model model,
                        RedirectAttributes redirectAttributes) {
        
        System.out.println("ERROR: Custom login method called - Spring Security should handle authentication!");
        System.out.println("Username: " + username);
        System.out.println("Password provided: " + (password != null ? "YES" : "NO"));
        
        // Try to authenticate user manually since Spring Security is not working
        try {
            // Check if user exists and authenticate
            User user = userRepository.findByEmail(username);
            
            if (user != null && password.equals(user.getPassword())) {
                // Check if admin is trying to login via student login page
                if ("ADMIN".equals(user.getRole())) {
                    System.out.println("ADMIN user trying to login from student login page - BLOCKED!");
                    redirectAttributes.addFlashAttribute("errorMessage", "Please use admin login page for admin access!");
                    return "redirect:/admin/login?error=Please use admin login page";
                }
                
                // Set user in session
                session.setAttribute("user", user);
                session.setAttribute("loggedInUser", user);
                System.out.println("Student login successful: " + user.getName());
                
                // Create activity record
                UserActivity activity = new UserActivity();
                activity.setUser(user);
                activity.setLoginTime(LocalDateTime.now());
                userActivityRepository.save(activity);
                session.setAttribute("activityId", activity.getId());
                
                return "redirect:/student/dashboard";
            } else {
                System.out.println("Authentication failed for user: " + username);
                model.addAttribute("errorMessage", "Invalid email or password!");
                return "login";
            }
        } catch (Exception e) {
            System.err.println("Error during login: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", "Login failed. Please try again!");
            return "login";
        }
    }
    
    // Custom success handler for Spring Security
    @GetMapping("/login-success")
    public String loginSuccess(HttpSession session, RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            return "redirect:/login?error";
        }
        
        try {
            // Create activity record
            UserActivity activity = new UserActivity();
            activity.setUser(user);
            activity.setLoginTime(LocalDateTime.now());
            userActivityRepository.save(activity);
            session.setAttribute("activityId", activity.getId());
            
            redirectAttributes.addFlashAttribute("successMessage", "Login successful! Welcome " + user.getName());
            return "redirect:/student/dashboard";
            
        } catch (Exception e) {
            System.err.println("Error creating login activity: " + e.getMessage());
            e.printStackTrace();
            return "redirect:/student/dashboard";
        }
    }
    
    
    @GetMapping("/logout")
    public String logout(HttpSession session){
        // Capture current user (if any) before invalidating session
        User currentUser = (User) session.getAttribute("user");
        
        Integer activityId = (Integer) session.getAttribute("activityId");
        if (activityId != null) {
            try {
                UserActivity activity = userActivityRepository.findById(activityId).orElse(null);
                if (activity != null) {
                    // Always update if logout_time is null, or if logout_type is null but logout_time is set
                    if (activity.getLogoutTime() == null || activity.getLogoutType() == null) {
                        if (activity.getLogoutTime() == null) {
                            activity.setLogoutTime(LocalDateTime.now());
                        }
                        activity.setLogoutType("USER_LOGOUT");
                        userActivityRepository.saveAndFlush(activity);
                        System.out.println("Logout: Updated activity ID " + activityId + " with USER_LOGOUT");
                        
                        // Remove activityId from session to prevent SessionListener from processing it
                        session.removeAttribute("activityId");
                    }
                }
            } catch (Exception e) {
                System.err.println("Error updating logout activity: " + e.getMessage());
                e.printStackTrace();
            }
        } else {
            System.out.println("Logout: No activityId found in session");
        }
        
        session.invalidate();
        
        // If admin logs out, send to homepage
        if (currentUser != null && "ADMIN".equals(currentUser.getRole())) {
            return "redirect:/";
        }
        
        // Default: go to student login page
        return "redirect:/login";
    }
}

