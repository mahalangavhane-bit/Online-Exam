-- Fix user roles to match Spring Security expectations
-- Update all student roles to uppercase

UPDATE user SET role = 'STUDENT' WHERE role = 'student';
UPDATE user SET role = 'ADMIN' WHERE role = 'admin';
UPDATE user SET role = 'FACULTY' WHERE role = 'faculty';

-- Verify the changes
SELECT 'Updated user roles:' as info;
SELECT id, name, email, role FROM user;

-- Check current authenticated user role
SELECT 'Mahi user details:' as info;
SELECT id, name, email, role FROM user WHERE email = 'mahi@gmail.com';
