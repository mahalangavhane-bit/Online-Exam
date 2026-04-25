import java.sql.*;
import java.util.Scanner;

public class CreateTablesAndData {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/online_exam?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        String username = "root";
        
        Scanner scanner = new Scanner(System.in);
        System.out.print("Enter MySQL password: ");
        String password = scanner.nextLine();
        
        try {
            System.out.println("Connecting to database...");
            Connection conn = DriverManager.getConnection(url, username, password);
            System.out.println("✅ Connected to database!");
            
            Statement stmt = conn.createStatement();
            
            // Create tables
            System.out.println("Creating tables...");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS subject (id INT AUTO_INCREMENT PRIMARY KEY, coursename VARCHAR(255), subjectname VARCHAR(255), course_header VARCHAR(255), notes TEXT, assingment TEXT)");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS exam (id INT AUTO_INCREMENT PRIMARY KEY, exam_name VARCHAR(255), subject VARCHAR(255), duration INT, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS question (id INT AUTO_INCREMENT PRIMARY KEY, exam_id INT, question_text TEXT, option_a VARCHAR(255), option_b VARCHAR(255), option_c VARCHAR(255), option_d VARCHAR(255), correct_answer VARCHAR(10), marks INT DEFAULT 1)");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS user (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(255), email VARCHAR(255) UNIQUE, password VARCHAR(255), role VARCHAR(50) DEFAULT 'student', selected_exam_id INT, exam_scheduled_date_time DATETIME)");
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS result (id INT AUTO_INCREMENT PRIMARY KEY, user_id INT, exam_id INT, score INT, total_marks INT, percentage DECIMAL(5,2), status VARCHAR(50), exam_date DATETIME)");
            
            // Clear existing data
            System.out.println("Clearing existing data...");
            stmt.executeUpdate("DELETE FROM subject");
            stmt.executeUpdate("DELETE FROM exam");
            stmt.executeUpdate("DELETE FROM question");
            
            // Insert test data
            System.out.println("Inserting test data...");
            String[] subjects = {
                "('BSC CS', 'HTML', 'Web Development', 'HTML5 basics', 'HTML assignments')",
                "('BSC CS', 'JavaScript', 'Web Development', 'JS basics', 'JS assignments')",
                "('BSC CS', 'React', 'Web Development', 'React basics', 'React assignments')",
                "('BSC CS', 'Python', 'Programming', 'Python basics', 'Python assignments')",
                "('BSC CS', 'SQL', 'Database', 'SQL basics', 'SQL assignments')",
                "('BSC IT', 'HTML', 'Web Development', 'HTML5 basics', 'HTML assignments')",
                "('BSC IT', 'JavaScript', 'Web Development', 'JS basics', 'JS assignments')",
                "('BSC IT', 'Python', 'Programming', 'Python basics', 'Python assignments')",
                "('GRAPHIC DESIGNING', 'Photoshop', 'Design Tools', 'PS basics', 'PS assignments')",
                "('GRAPHIC DESIGNING', 'Illustrator', 'Design Tools', 'AI basics', 'AI assignments')",
                "('Data Science (DS)', 'Python', 'Programming', 'Python for DS', 'Python DS assignments')",
                "('Data Science (DS)', 'Machine Learning', 'AI/ML', 'ML basics', 'ML assignments')",
                "('DIGITAL MARKETING', 'SEO', 'Marketing', 'SEO basics', 'SEO assignments')",
                "('DIGITAL MARKETING', 'Social Media', 'Marketing', 'SMM basics', 'SMM assignments')",
                "('CYBER SECURITY', 'Ethical Hacking', 'Security', 'Hacking basics', 'Hacking assignments')"
            };
            
            for (String subject : subjects) {
                stmt.executeUpdate("INSERT INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES " + subject);
            }
            
            // Insert exams
            String[] exams = {
                "('BSC CS', 'HTML', 60, NOW())",
                "('BSC CS', 'JavaScript', 60, NOW())",
                "('BSC CS', 'Python', 60, NOW())",
                "('BSC IT', 'HTML', 60, NOW())",
                "('GRAPHIC DESIGNING', 'Photoshop', 60, NOW())",
                "('Data Science (DS)', 'Python', 60, NOW())",
                "('DIGITAL MARKETING', 'SEO', 60, NOW())",
                "('CYBER SECURITY', 'Ethical Hacking', 60, NOW())"
            };
            
            for (String exam : exams) {
                stmt.executeUpdate("INSERT INTO exam (exam_name, subject, duration, created_at) VALUES " + exam);
            }
            
            // Verify data
            System.out.println("\n=== VERIFICATION ===");
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as total_subjects FROM subject");
            if (rs.next()) {
                System.out.println("Total subjects: " + rs.getInt("total_subjects"));
            }
            
            rs = stmt.executeQuery("SELECT COUNT(*) as total_exams FROM exam");
            if (rs.next()) {
                System.out.println("Total exams: " + rs.getInt("total_exams"));
            }
            
            rs = stmt.executeQuery("SELECT DISTINCT coursename FROM subject ORDER BY coursename");
            System.out.println("\nAvailable courses:");
            while (rs.next()) {
                System.out.println("- " + rs.getString("coursename"));
            }
            
            rs = stmt.executeQuery("SELECT subjectname FROM subject WHERE coursename = 'BSC CS' ORDER BY subjectname");
            System.out.println("\nBSC CS subjects:");
            while (rs.next()) {
                System.out.println("- " + rs.getString("subjectname"));
            }
            
            conn.close();
            System.out.println("\n✅ Tables created and data imported successfully!");
            System.out.println("Now restart your application and visit: http://localhost:8083/register");
            
        } catch (SQLException e) {
            System.out.println("❌ Error: " + e.getMessage());
            System.out.println("Please check:");
            System.out.println("1. MySQL is running");
            System.out.println("2. Database 'online_exam' exists");
            System.out.println("3. Username/password is correct");
        }
    }
}
