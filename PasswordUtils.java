package com.onlineexam.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class PasswordUtils {
    
    private static final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
    
    /**
     * Encode a raw password using BCrypt
     * @param rawPassword - The plain text password
     * @return - Encoded password hash
     */
    public static String encodePassword(String rawPassword) {
        return encoder.encode(rawPassword);
    }
    
    /**
     * Verify a raw password against encoded password
     * @param rawPassword - The plain text password to verify
     * @param encodedPassword - The stored encoded password
     * @return - true if password matches, false otherwise
     */
    public static boolean verifyPassword(String rawPassword, String encodedPassword) {
        return encoder.matches(rawPassword, encodedPassword);
    }
    
    /**
     * Generate encoded passwords for common passwords
     */
    public static void generateCommonPasswords() {
        String[] commonPasswords = {
            "admin123", "password", "123456", "student123", 
            "mahi123", "teacher123", "test123", "admin"
        };
        
        System.out.println("=== Common Passwords with BCrypt ===");
        for (String password : commonPasswords) {
            String encoded = encodePassword(password);
            System.out.println("Password: " + password + " -> " + encoded);
        }
    }
    
    public static void main(String[] args) {
        // Generate some example passwords
        generateCommonPasswords();
        
        // Example usage
        String plainPassword = "mahi123";
        String hashedPassword = encodePassword(plainPassword);
        
        System.out.println("\n=== Example Usage ===");
        System.out.println("Plain Password: " + plainPassword);
        System.out.println("Hashed Password: " + hashedPassword);
        System.out.println("Verification: " + verifyPassword(plainPassword, hashedPassword));
    }
}
