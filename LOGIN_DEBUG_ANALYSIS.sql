-- =====================================================
-- LOGIN FUNCTIONALITY DEBUG ANALYSIS
-- =====================================================

-- Check current database state
SELECT '=== LOGIN DEBUG ANALYSIS ===' as info;

-- 1. Check if database and tables exist
SELECT '=== DATABASE STRUCTURE CHECK ===' as info;
SHOW DATABASES LIKE 'online_exam';
USE online_exam;
SHOW TABLES;

-- 2. Check users table structure
SELECT '=== USERS TABLE STRUCTURE ===' as info;
DESCRIBE users;

-- 3. Check actual user data
SELECT '=== USER DATA ANALYSIS ===' as info;
SELECT 
    COUNT(*) as total_users,
    COUNT(DISTINCT role) as distinct_roles,
    COUNT(CASE WHEN email IS NULL OR email = '' THEN 1 END) as empty_email,
    COUNT(CASE WHEN password IS NULL OR password = '' THEN 1 END) as empty_password,
    COUNT(CASE WHEN role IS NULL OR role = '' THEN 1 END) as empty_role,
    COUNT(CASE WHEN selected_exam_id IS NULL THEN 1 END) as no_exam_assigned
FROM users;

-- 4. Check specific test user
SELECT '=== TEST USER CHECK ===' as info;
SELECT 
    id,
    name,
    email,
    password,
    role,
    selected_exam_id,
    CASE 
        WHEN email IS NULL OR email = '' THEN 'EMPTY_EMAIL'
        WHEN password IS NULL OR password = '' THEN 'EMPTY_PASSWORD'
        WHEN role IS NULL OR role = '' THEN 'EMPTY_ROLE'
        ELSE 'VALID_USER'
    END as user_status
FROM users 
WHERE email = 'mahi@gmail.com';

-- 5. Create/update test user if needed
SELECT '=== CREATING/UPDATING TEST USER ===' as info;

-- Delete existing test user to ensure clean state
DELETE FROM users WHERE email = 'mahi@gmail.com';

-- Create test user with proper data
INSERT INTO users (name, email, password, role, selected_exam_id) 
VALUES ('Mahi Student', 'mahi@gmail.com', 'mahi123', 'STUDENT', 1);

-- Verify test user creation
SELECT '=== TEST USER VERIFICATION ===' as info;
SELECT 
    id,
    name,
    email,
    password,
    role,
    selected_exam_id,
    'TEST_USER_CREATED' as status
FROM users 
WHERE email = 'mahi@gmail.com';

-- 6. Test authentication query
SELECT '=== AUTHENTICATION QUERY TEST ===' as info;
SELECT 
    u.id,
    u.email,
    u.password,
    u.role,
    CASE 
        WHEN u.email = 'mahi@gmail.com' AND u.password = 'mahi123' THEN 'AUTH_SUCCESS'
        WHEN u.email = 'mahi@gmail.com' THEN 'WRONG_PASSWORD'
        WHEN u.password = 'mahi123' THEN 'WRONG_EMAIL'
        ELSE 'NO_MATCH'
    END as auth_test_result
FROM users u
WHERE u.email = 'mahi@gmail.com';

-- 7. Check for any security-related issues
SELECT '=== SECURITY CHECK ===' as info;
SELECT 
    'users' as table_name,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT,
    CASE 
        WHEN COLUMN_NAME = 'email' THEN 'LOGIN_FIELD'
        WHEN COLUMN_NAME = 'password' THEN 'LOGIN_FIELD'
        WHEN COLUMN_NAME = 'role' THEN 'SECURITY_FIELD'
        WHEN COLUMN_NAME = 'selected_exam_id' THEN 'USER_DATA'
        ELSE 'OTHER_FIELD'
    END as field_purpose
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'online_exam' AND TABLE_NAME = 'users'
ORDER BY ORDINAL_POSITION;

-- 8. Final verification
SELECT '=== FINAL VERIFICATION ===' as info;

SELECT 
    'DATABASE_CONNECTION' as check_type,
    CASE 
        WHEN COUNT(*) > 0 THEN 'OK'
        ELSE 'FAILED'
    END as status
FROM users;

SELECT 
    'TEST_USER_EXISTS' as check_type,
    CASE 
        WHEN COUNT(*) > 0 THEN 'OK'
        ELSE 'FAILED'
    END as status,
    COUNT(*) as user_count
FROM users 
WHERE email = 'mahi@gmail.com';

SELECT 
    'AUTHENTICATION_POSSIBLE' as check_type,
    CASE 
        WHEN COUNT(*) > 0 THEN 'OK'
        ELSE 'FAILED'
    END as status
FROM users 
WHERE email = 'mahi@gmail.com' AND password = 'mahi123';

SELECT '=== LOGIN DEBUG ANALYSIS COMPLETE ===' as info;
