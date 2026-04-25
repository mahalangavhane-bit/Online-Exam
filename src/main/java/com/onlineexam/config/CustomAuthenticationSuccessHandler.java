package com.onlineexam.config;

import com.onlineexam.model.User;
import com.onlineexam.model.UserActivity;
import com.onlineexam.repository.UserRepository;
import com.onlineexam.repository.UserActivityRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.time.LocalDateTime;

@Component
public class CustomAuthenticationSuccessHandler implements AuthenticationSuccessHandler {

    private final UserRepository userRepository;
    private final UserActivityRepository userActivityRepository;

    public CustomAuthenticationSuccessHandler(UserRepository userRepository, 
                                       UserActivityRepository userActivityRepository) {
        this.userRepository = userRepository;
        this.userActivityRepository = userActivityRepository;
    }

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request, 
                                  HttpServletResponse response, 
                                  Authentication authentication) throws IOException, ServletException {
        
        String email = authentication.getName();
        String requestURI = request.getRequestURI();
        
        System.out.println("=== AUTHENTICATION SUCCESS HANDLER ===");
        System.out.println("Authenticated user: " + email);
        System.out.println("Request URI: " + requestURI);
        
        try {
            // Get user from database
            User user = userRepository.findByEmail(email);
            
            if (user == null) {
                System.err.println("ERROR: User not found after authentication: " + email);
                response.sendRedirect("/login?error");
                return;
            }
            
            System.out.println("User found: " + user.getName());
            System.out.println("User Role: " + user.getRole());
            
            // Check if admin is trying to login from student login page
            if ("ADMIN".equals(user.getRole()) && requestURI.contains("/login") && !requestURI.contains("/admin/")) {
                System.out.println("ADMIN user trying to login from student login page - BLOCKED!");
                response.sendRedirect("/admin/login?error=Please use admin login page");
                return;
            }
            
            // Refresh user from database to load selectedExam relationship
            user = userRepository.findById(user.getId()).orElseThrow();
            
            // Get session and set user attributes
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("loggedInUser", user);
            System.out.println("Session user set: " + user.getName());
            
            // Create activity record
            UserActivity activity = new UserActivity();
            activity.setUser(user);
            activity.setLoginTime(LocalDateTime.now());
            userActivityRepository.save(activity);
            session.setAttribute("activityId", activity.getId());
            System.out.println("Activity saved with ID: " + activity.getId());
            
            // Redirect to dashboard based on role
            if ("ADMIN".equals(user.getRole())) {
                System.out.println("Redirecting ADMIN to: /admin/dashboard");
                response.sendRedirect("/admin/dashboard");
            } else {
                System.out.println("Redirecting STUDENT to: /student/dashboard");
                response.sendRedirect("/student/dashboard");
            }
            
        } catch (Exception e) {
            System.err.println("Error in authentication success handler: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("/student/dashboard"); // Fallback redirect
        }
    }
}
