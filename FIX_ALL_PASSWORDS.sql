-- =====================================================
-- FIX ALL STUDENT PASSWORDS TO PLAIN TEXT
-- =====================================================

-- First, let's see current passwords
SELECT email, password, name, role FROM users;

-- Update mahi@gmail.com password
UPDATE users 
SET password = 'mahi123' 
WHERE email = 'mahi@gmail.com';

-- Update all student passwords to plain text
UPDATE users 
SET password = CASE 
    WHEN email LIKE '%mahi%' THEN 'mahi123'
    WHEN email LIKE '%test%' THEN 'test123'
    WHEN email LIKE '%student%' THEN 'student123'
    WHEN email LIKE '%admin%' THEN 'admin123'
    ELSE 'password123'
END
WHERE role = 'student' AND password LIKE '$2a$%';

-- Update admin password to plain text
UPDATE users 
SET password = 'admin123' 
WHERE email = 'admin@admin.com' AND password LIKE '$2a$%';

-- Verify all updates
SELECT email, password, name, role FROM users 
WHERE role IN ('student', 'admin')
ORDER BY role, email;

-- Check specifically for mahi
SELECT email, password, name, role FROM users 
WHERE email = 'mahi@gmail.com';

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Count BCrypt passwords (should be 0 after update)
SELECT COUNT(*) as bcrypt_count 
FROM users 
WHERE password LIKE '$2a$%';

-- Count plain text passwords (should be all after update)
SELECT COUNT(*) as plain_count 
FROM users 
WHERE password NOT LIKE '$2a$%';

-- Show all users with their passwords
SELECT 
    email,
    password,
    name,
    role,
    CASE 
        WHEN password LIKE '$2a$%' THEN 'BCRYPT'
        ELSE 'PLAIN TEXT'
    END as password_type
FROM users 
ORDER BY role, email;
