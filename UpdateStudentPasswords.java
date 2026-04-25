import org.springframework.boot.CommandLineRunner;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.onlineexam.model.User;
import com.onlineexam.repository.UserRepository;
import java.util.List;

@Component
public class UpdateStudentPasswords implements CommandLineRunner {
    
    @Autowired
    private UserRepository userRepository;
    
    @Override
    public void run(String... args) throws Exception {
        System.out.println("=== UPDATING STUDENT PASSWORDS TO PLAIN TEXT ===");
        
        // Get all student users
        List<User> students = userRepository.findByRole("student");
        
        for (User student : students) {
            String email = student.getEmail();
            String currentPassword = student.getPassword();
            
            System.out.println("User: " + email);
            System.out.println("Current Password: " + currentPassword);
            
            // Check if password is BCrypt (starts with $2a$)
            if (currentPassword != null && currentPassword.startsWith("$2a$")) {
                // Update to plain text
                String plainPassword = getPlainPasswordFromEmail(email);
                student.setPassword(plainPassword);
                userRepository.save(student);
                System.out.println("Updated to: " + plainPassword);
            } else {
                System.out.println("Already plain text: " + currentPassword);
            }
            System.out.println("---");
        }
        
        System.out.println("=== PASSWORD UPDATE COMPLETED ===");
    }
    
    private String getPlainPasswordFromEmail(String email) {
        // Extract password from email or use default
        if (email.contains("mahi")) {
            return "mahi123";
        } else if (email.contains("@test.com")) {
            return "mahi123";
        } else if (email.contains("admin")) {
            return "admin123";
        } else {
            return "password123";
        }
    }
}
