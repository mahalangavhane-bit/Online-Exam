package com.onlineexam.config;

import com.onlineexam.model.User;
import com.onlineexam.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.stereotype.Component;

@Component
public class CustomAuthenticationProvider implements AuthenticationProvider {

    private final UserRepository userRepository;

    public CustomAuthenticationProvider(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public Authentication authenticate(Authentication authentication) throws AuthenticationException {
        String email = authentication.getName();
        String password = authentication.getCredentials().toString();

        System.out.println("=== CUSTOM AUTHENTICATION PROVIDER ===");
        System.out.println("Email: " + email);
        System.out.println("Password provided: " + (password != null ? "YES" : "NO"));

        try {
            User user = userRepository.findByEmail(email);
            
            if (user == null) {
                System.out.println("ERROR: User not found for email: " + email);
                throw new BadCredentialsException("User not found");
            }

            System.out.println("User found: " + user.getName());
            System.out.println("User Role: " + user.getRole());
            System.out.println("Password match: " + password.equals(user.getPassword()));

            if (!password.equals(user.getPassword())) {
                System.out.println("ERROR: Password mismatch for user: " + email);
                throw new BadCredentialsException("Invalid password");
            }

            // Create authentication token with user authorities
            return new UsernamePasswordAuthenticationToken(
                email,
                password,
                java.util.List.of(new SimpleGrantedAuthority("ROLE_" + user.getRole()))
            );

        } catch (Exception e) {
            System.err.println("Authentication error: " + e.getMessage());
            throw new BadCredentialsException("Authentication failed: " + e.getMessage());
        }
    }

    @Override
    public boolean supports(Class<?> authentication) {
        return authentication.equals(UsernamePasswordAuthenticationToken.class);
    }
}
