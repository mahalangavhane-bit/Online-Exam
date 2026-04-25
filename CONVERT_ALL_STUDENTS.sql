-- =====================================================
-- CONVERT ALL STUDENT PASSWORDS TO PLAIN TEXT
-- =====================================================

-- First, see current status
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
WHERE role = 'student'
ORDER BY email;

-- Convert ALL student passwords to plain text
UPDATE users 
SET password = CASE 
    WHEN email LIKE '%mahi%' THEN 'mahi123'
    WHEN email LIKE '%test%' THEN 'test123'
    WHEN email LIKE '%student%' THEN 'student123'
    WHEN email LIKE '%demo%' THEN 'demo123'
    WHEN email LIKE '%user%' THEN 'user123'
    WHEN email LIKE '%@gmail.com%' AND email NOT LIKE '%mahi%' THEN 'gmail123'
    ELSE 'password123'
END
WHERE role = 'student';

-- Verify the conversion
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
WHERE role = 'student'
ORDER BY email;

-- Count students with plain text passwords (should be all)
SELECT 
    COUNT(*) as total_students,
    SUM(CASE WHEN password NOT LIKE '$2a$%' THEN 1 ELSE 0 END) as plain_text_count,
    SUM(CASE WHEN password LIKE '$2a$%' THEN 1 ELSE 0 END) as bcrypt_count
FROM users 
WHERE role = 'student';

-- =====================================================
-- SPECIFIC STUDENT UPDATES
-- =====================================================

-- Update mahi@gmail.com specifically
UPDATE users 
SET password = 'mahi123' 
WHERE email = 'mahi@gmail.com' AND role = 'student';

-- Update common test students
UPDATE users 
SET password = 'test123' 
WHERE email LIKE '%@test.com%' AND role = 'student';

-- Update gmail students
UPDATE users 
SET password = 'gmail123' 
WHERE email LIKE '%@gmail.com%' AND role = 'student' AND email NOT LIKE '%mahi%';

-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

-- Show all students with plain text passwords
SELECT 
    email as 'Student Email',
    password as 'Plain Password',
    name as 'Student Name'
FROM users 
WHERE role = 'student' AND password NOT LIKE '$2a$%'
ORDER BY email;

-- Confirm no BCrypt passwords remain for students
SELECT 
    COUNT(*) as remaining_bcrypt_students
FROM users 
WHERE role = 'student' AND password LIKE '$2a$%';
