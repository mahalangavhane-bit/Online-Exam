-- =====================================================
-- QUICK STUDENT PASSWORD FIX - ALL PLAIN TEXT
-- =====================================================

-- UPDATE ALL STUDENT PASSWORDS TO PLAIN TEXT
UPDATE users SET password = 'mahi123' WHERE email = 'mahi@gmail.com';
UPDATE users SET password = 'test123' WHERE email LIKE '%@test.com%' AND role = 'student';
UPDATE users SET password = 'student123' WHERE role = 'student' AND email NOT LIKE '%mahi%' AND email NOT LIKE '%test%';

-- VERIFY ALL STUDENTS HAVE PLAIN TEXT PASSWORDS
SELECT email, password, name, role FROM users WHERE role = 'student' ORDER BY email;

-- SPECIFICALLY CHECK MAHI
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';

-- COUNT PLAIN TEXT STUDENTS (should be all)
SELECT COUNT(*) as plain_text_students FROM users WHERE role = 'student' AND password NOT LIKE '$2a$%';
