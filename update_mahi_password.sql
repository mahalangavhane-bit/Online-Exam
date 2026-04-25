-- =====================================================
-- UPDATE MAHI PASSWORD TO PLAIN TEXT
-- =====================================================

-- Check current mahi user
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';

-- Update mahi password to plain text
UPDATE users 
SET password = 'mahi123' 
WHERE email = 'mahi@gmail.com';

-- Verify update
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';

-- =====================================================
-- UPDATE ALL STUDENT PASSWORDS TO PLAIN TEXT
-- =====================================================

-- Update all student passwords to plain text (if they are BCrypt)
UPDATE users 
SET password = CASE 
    WHEN email = 'mahi@gmail.com' THEN 'mahi123'
    WHEN email LIKE '%@test.com' THEN 'mahi123'
    ELSE password
END
WHERE role = 'student';

-- Check all student users
SELECT email, password, name, role FROM users WHERE role = 'student';
