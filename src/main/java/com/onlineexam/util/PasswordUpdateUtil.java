package com.onlineexam.util;

import com.onlineexam.model.User;
import com.onlineexam.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class PasswordUpdateUtil {

    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private PasswordEncoder passwordEncoder;

    public void updateAdminPassword() {
        User admin = userRepository.findByEmail("admin@admin.com");
        if (admin != null) {
            // Check if password is not already BCrypt encoded
            if (!admin.getPassword().startsWith("$2a$") && !admin.getPassword().startsWith("$2b$")) {
                String oldPassword = admin.getPassword();
                admin.setPassword(passwordEncoder.encode("admin123"));
                userRepository.save(admin);
                System.out.println("Admin password updated from '" + oldPassword + "' to BCrypt encoded version");
            } else {
                System.out.println("Admin password is already BCrypt encoded");
            }
        } else {
            System.out.println("Admin user not found");
        }
    }
}
