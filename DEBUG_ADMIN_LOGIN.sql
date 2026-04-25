-- Debug Admin Login Issues
-- Check if admin user exists and has correct data

-- Step 1: Check if admin user exists
SELECT '=== CHECKING ADMIN USER ===' as info;
SELECT id, name, email, password, role FROM user WHERE email = 'admin@admin.com';

-- Step 2: Check all admin users
SELECT '=== ALL ADMIN USERS ===' as info;
SELECT id, name, email, password, role FROM user WHERE role = 'ADMIN';

-- Step 3: Check if admin login page is accessible
-- (This will be checked in browser)

-- Step 4: Create admin user if not exists
INSERT IGNORE INTO user (name, email, password, role) 
VALUES ('Admin', 'admin@admin.com', 'admin123', 'ADMIN');

-- Step 5: Update admin password if needed
UPDATE user SET password = 'admin123', role = 'ADMIN' WHERE email = 'admin@admin.com';

-- Step 6: Verify final admin user
SELECT '=== FINAL ADMIN USER ===' as info;
SELECT id, name, email, password, role FROM user WHERE email = 'admin@admin.com';

-- Step 7: Check recent activities
SELECT '=== RECENT ACTIVITIES ===' as info;
SELECT user_id, login_time, logout_time, logout_type FROM user_activity ORDER BY login_time DESC LIMIT 5;
