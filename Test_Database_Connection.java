import java.sql.*;

public class Test_Database_Connection {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/online_exam";
        String username = "root";
        String password = "";
        
        try {
            System.out.println("Testing database connection...");
            
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Connect to database
            Connection conn = DriverManager.getConnection(url, username, password);
            System.out.println("✅ Database connected successfully!");
            
            // Check if subject table exists and has data
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM subject");
            
            if (rs.next()) {
                int count = rs.getInt("count");
                System.out.println("📊 Subject table has " + count + " records");
                
                if (count > 0) {
                    // Show first 5 courses
                    rs = stmt.executeQuery("SELECT DISTINCT coursename FROM subject LIMIT 5");
                    System.out.println("📚 Available courses:");
                    while (rs.next()) {
                        System.out.println("  - " + rs.getString("coursename"));
                    }
                    
                    // Show subjects for BSC CS
                    rs = stmt.executeQuery("SELECT subjectname FROM subject WHERE coursename = 'BSC CS' LIMIT 5");
                    System.out.println("📝 BSC CS subjects:");
                    while (rs.next()) {
                        System.out.println("  - " + rs.getString("subjectname"));
                    }
                } else {
                    System.out.println("❌ Subject table is empty! Please import SQL data.");
                }
            }
            
            conn.close();
            System.out.println("✅ Test completed successfully!");
            
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL driver not found: " + e.getMessage());
        } catch (SQLException e) {
            System.out.println("❌ Database error: " + e.getMessage());
            System.out.println("Please check:");
            System.out.println("1. MySQL is running");
            System.out.println("2. Database 'online_exam' exists");
            System.out.println("3. Username/password is correct");
        }
    }
}
