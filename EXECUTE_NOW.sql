-- =====================================================
-- EXECUTE NOW - STUDENT PASSWORD FIX
-- =====================================================

-- DELETE ALL STUDENT USERS
DELETE FROM results WHERE user_id IN (SELECT id FROM users WHERE role = 'student');
DELETE FROM users WHERE role = 'student';

-- CREATE NEW STUDENT USERS WITH PLAIN TEXT PASSWORDS
INSERT INTO users (name, email, password, role, selected_exam_id) VALUES 
('Mahi', 'mahi@gmail.com', 'mahi123', 'student', 1),
('Test Student', 'test@test.com', 'test123', 'student', 1),
('Demo Student', 'demo@demo.com', 'demo123', 'student', 1);

-- VERIFY ALL STUDENTS
SELECT email, password, name, role FROM users WHERE role = 'student' ORDER BY email;
