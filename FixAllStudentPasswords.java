import org.springframework.boot.CommandLineRunner;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import com.onlineexam.model.User;
import com.onlineexam.repository.UserRepository;
import java.util.List;

@Component
@Transactional
public class FixAllStudentPasswords implements CommandLineRunner {
    
    @Autowired
    private UserRepository userRepository;
    
    @Override
    public void run(String... args) throws Exception {
        System.out.println("=== FIXING ALL STUDENT PASSWORDS TO PLAIN TEXT ===");
        
        // Get all users
        List<User> allUsers = userRepository.findAll();
        
        int updatedCount = 0;
        int skippedCount = 0;
        
        for (User user : allUsers) {
            String email = user.getEmail();
            String currentPassword = user.getPassword();
            
            System.out.println("\nProcessing User: " + email);
            System.out.println("Current Password: " + currentPassword);
            
            // Check if password is BCrypt (starts with $2a$)
            if (currentPassword != null && currentPassword.startsWith("$2a$")) {
                // Set plain text password based on email
                String plainPassword = getPlainPassword(email);
                user.setPassword(plainPassword);
                userRepository.save(user);
                updatedCount++;
                System.out.println("✅ UPDATED to: " + plainPassword);
            } else {
                skippedCount++;
                System.out.println("⏭️ SKIPPED (already plain text): " + currentPassword);
            }
        }
        
        System.out.println("\n=== SUMMARY ===");
        System.out.println("Total Users: " + allUsers.size());
        System.out.println("Updated: " + updatedCount);
        System.out.println("Skipped: " + skippedCount);
        System.out.println("=== PASSWORD FIX COMPLETED ===");
        
        // Verify updates
        System.out.println("\n=== VERIFICATION ===");
        List<User> verifyUsers = userRepository.findAll();
        for (User user : verifyUsers) {
            System.out.println(user.getEmail() + " -> " + user.getPassword());
        }
    }
    
    private String getPlainPassword(String email) {
        // Generate plain text password based on email
        if (email.contains("mahi")) {
            return "mahi123";
        } else if (email.contains("admin")) {
            return "admin123";
        } else if (email.contains("test")) {
            return "test123";
        } else if (email.contains("student")) {
            return "student123";
        } else {
            return "password123";
        }
    }
}
