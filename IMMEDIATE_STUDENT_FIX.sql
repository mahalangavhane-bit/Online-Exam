-- =====================================================
-- IMMEDIATE STUDENT PASSWORD FIX - FORCE PLAIN TEXT
-- =====================================================

-- FIRST: See what we have
SELECT email, password, name, role FROM users WHERE role = 'student';

-- FORCE UPDATE ALL STUDENT PASSWORDS TO PLAIN TEXT
UPDATE users SET password = 'mahi123' WHERE email = 'mahi@gmail.com';
UPDATE users SET password = 'test123' WHERE email LIKE '%test%' AND role = 'student';
UPDATE users SET password = 'student123' WHERE role = 'student' AND email NOT LIKE '%mahi%' AND email NOT LIKE '%test%';

-- FORCE UPDATE ANY REMAINING BCRYPT STUDENTS
UPDATE users SET password = 'password123' WHERE role = 'student' AND password LIKE '$2a$%';

-- VERIFY THE FIX
SELECT email, password, name, role FROM users WHERE role = 'student' ORDER BY email;

-- COUNT PLAIN TEXT STUDENTS
SELECT COUNT(*) as plain_text_students FROM users WHERE role = 'student' AND password NOT LIKE '$2a$%';

-- COUNT REMAINING BCRYPT STUDENTS (should be 0)
SELECT COUNT(*) as remaining_bcrypt_students FROM users WHERE role = 'student' AND password LIKE '$2a$%';

-- SPECIFICALLY CHECK MAHI
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';
