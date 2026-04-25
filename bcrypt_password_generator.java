import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class BCryptPasswordGenerator {
    
    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        
        // Example passwords to encode
        String[] passwords = {
            "admin123",
            "password",
            "123456",
            "student123",
            "mahi123",
            "teacher123"
        };
        
        System.out.println("=== BCrypt Password Generator ===");
        System.out.println("Generated passwords for your application:");
        System.out.println();
        
        for (String password : passwords) {
            String encodedPassword = encoder.encode(password);
            System.out.println("Original: " + password);
            System.out.println("Encoded:  " + encodedPassword);
            System.out.println();
        }
        
        // Example of checking password
        String rawPassword = "admin123";
        String storedHash = "$2a$10$N.zmdr9k7uOCQb376NoSu1r.CySOxVj5ZKqZp3qZpNqNqNqN";
        
        System.out.println("=== Password Verification Example ===");
        System.out.println("Raw Password: " + rawPassword);
        System.out.println("Stored Hash:  " + storedHash);
        System.out.println("Password Matches: " + encoder.matches(rawPassword, storedHash));
        System.out.println();
        
        // Interactive password encoder
        System.out.println("=== Interactive Password Encoder ===");
        String interactivePassword = "yourPasswordHere"; // Change this
        String interactiveEncoded = encoder.encode(interactivePassword);
        System.out.println("Your Password: " + interactivePassword);
        System.out.println("Encoded Password: " + interactiveEncoded);
    }
    
    // Method to encode password in your application
    public static String encodePassword(String rawPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.encode(rawPassword);
    }
    
    // Method to verify password in your application
    public static boolean verifyPassword(String rawPassword, String encodedPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.matches(rawPassword, encodedPassword);
    }
}
