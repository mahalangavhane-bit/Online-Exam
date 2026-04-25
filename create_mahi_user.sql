-- =====================================================
-- CREATE MAHI USER WITH SIMPLE PASSWORD
-- =====================================================

-- Check if user exists
SELECT * FROM users WHERE email = 'mahi@gmail.com';

-- If not exists, create new user
INSERT INTO users (name, email, password, role, created_at) 
VALUES ('Mahi', 'mahi@gmail.com', 'mahi123', 'student', NOW());

-- If exists but password is BCrypt, update to plain text
UPDATE users 
SET password = 'mahi123' 
WHERE email = 'mahi@gmail.com';

-- Verify user creation
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';

-- =====================================================
-- ALTERNATIVE: Use existing mahi@test.com
-- =====================================================

-- Check existing mahi user
SELECT * FROM users WHERE email LIKE '%mahi%';

-- Update existing mahi user to gmail
UPDATE users 
SET email = 'mahi@gmail.com' 
WHERE email LIKE '%mahi%' AND email != 'admin@admin.com';

-- Verify update
SELECT email, password, name, role FROM users WHERE email LIKE '%mahi%';
