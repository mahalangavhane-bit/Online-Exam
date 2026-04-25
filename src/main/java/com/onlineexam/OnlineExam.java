
package com.onlineexam;

import com.onlineexam.listener.SessionListener;
import com.onlineexam.model.User;
import com.onlineexam.repository.UserRepository;
import com.onlineexam.util.PasswordUpdateUtil;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletListenerRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.security.crypto.password.PasswordEncoder;
import java.util.List;

@SpringBootApplication
@EnableScheduling
public class OnlineExam {
    public static void main(String[] args) {
        SpringApplication.run(OnlineExam.class, args);
    }
    
    @Bean
    public ServletListenerRegistrationBean<SessionListener> sessionListenerRegistrationBean(SessionListener sessionListener) {
        ServletListenerRegistrationBean<SessionListener> registrationBean = new ServletListenerRegistrationBean<>();
        registrationBean.setListener(sessionListener);
        return registrationBean;
    }
    
    @Bean
    CommandLineRunner 
            init(UserRepository userRepository, PasswordEncoder passwordEncoder, PasswordUpdateUtil passwordUpdateUtil){
                return args ->{
                    if(userRepository.findByEmail("admin@admin.com")==null){
                        User admin = new User();
                        admin.setName("Admin");
                        admin.setEmail("admin@admin.com");
                        // Simple password storage (NO BCRYPT)
                        admin.setPassword("admin123");
                        admin.setRole("ADMIN");
                        userRepository.save(admin);
                        System.out.println("Admin user Created!");
                    } else {
                        // Update existing admin password to plain text
                        User admin = userRepository.findByEmail("admin@admin.com");
                        if (admin != null) {
                            admin.setPassword("admin123");
                            userRepository.save(admin);
                            System.out.println("Admin password updated to plain text!");
                        }
                    }
                    
                    // Update all student passwords to plain text (same approach as admin)
                    List<User> students = userRepository.findByRole("student");
                    for (User student : students) {
                        if (student.getPassword() != null && student.getPassword().startsWith("$2a$")) {
                            // Convert to plain text based on email
                            String plainPassword = getPlainPasswordFromEmail(student.getEmail());
                            student.setPassword(plainPassword);
                            userRepository.save(student);
                            System.out.println("Student password updated to plain text: " + student.getEmail() + " -> " + plainPassword);
                        }
                    }
                };
            }
            
            private String getPlainPasswordFromEmail(String email) {
                if (email.contains("mahi")) {
                    return "mahi123";
                } else if (email.contains("test")) {
                    return "test123";
                } else if (email.contains("demo")) {
                    return "demo123";
                } else if (email.contains("student")) {
                    return "student123";
                } else {
                    return "password123";
                }
            }
}
