package com.onlineexam.config;

import com.onlineexam.repository.UserRepository;
import com.onlineexam.repository.UserActivityRepository;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AuthenticationConfig {

    @Bean
    public CustomAuthenticationSuccessHandler customAuthenticationSuccessHandler(UserRepository userRepository, 
                                                                 UserActivityRepository userActivityRepository) {
        return new CustomAuthenticationSuccessHandler(userRepository, userActivityRepository);
    }
    
    @Bean
    public CustomAuthenticationProvider customAuthenticationProvider(UserRepository userRepository) {
        return new CustomAuthenticationProvider(userRepository);
    }
}
