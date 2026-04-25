// SIMPLE PASSWORD HANDLING - NO BCRYPT

public class SimplePasswordHandling {
    
    // Method to store password as plain text (NOT RECOMMENDED FOR PRODUCTION)
    public static String storePlainPassword(String password) {
        return password; // Store as-is
    }
    
    // Method to verify plain password
    public static boolean verifyPlainPassword(String inputPassword, String storedPassword) {
        return inputPassword.equals(storedPassword);
    }
    
    // Method to encode password with Base64 (simple encoding)
    public static String encodeBase64(String password) {
        return java.util.Base64.getEncoder().encodeToString(password.getBytes());
    }
    
    // Method to decode Base64 password
    public static String decodeBase64(String encodedPassword) {
        return new String(java.util.Base64.getDecoder().decode(encodedPassword));
    }
    
    // Method to create simple hash (MD5)
    public static String createMD5Hash(String password) {
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("MD5");
            byte[] messageDigest = md.digest(password.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : messageDigest) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            return null;
        }
    }
    
    // Main method for testing
    public static void main(String[] args) {
        String password = "mahi123";
        
        System.out.println("=== SIMPLE PASSWORD HANDLING ===");
        System.out.println("Original Password: " + password);
        
        // Plain text
        System.out.println("Plain Text: " + storePlainPassword(password));
        
        // Base64 encoding
        String base64Encoded = encodeBase64(password);
        System.out.println("Base64 Encoded: " + base64Encoded);
        System.out.println("Base64 Decoded: " + decodeBase64(base64Encoded));
        
        // MD5 hash
        String md5Hash = createMD5Hash(password);
        System.out.println("MD5 Hash: " + md5Hash);
        
        // Verification examples
        System.out.println("\n=== VERIFICATION EXAMPLES ===");
        System.out.println("Plain verification: " + verifyPlainPassword(password, storePlainPassword(password)));
        System.out.println("Base64 verification: " + verifyPlainPassword(password, base64Encoded));
    }
}
