-- =====================================================
-- ULTIMATE STUDENT PASSWORD FIX - GUARANTEED PLAIN TEXT
-- =====================================================

-- STEP 1: DELETE ALL STUDENT USERS (if they exist)
DELETE FROM results WHERE user_id IN (SELECT id FROM users WHERE role = 'student');
DELETE FROM users WHERE role = 'student';

-- STEP 2: CREATE NEW STUDENT USERS WITH PLAIN TEXT PASSWORDS
INSERT INTO users (name, email, password, role, selected_exam_id) VALUES 
('Mahi', 'mahi@gmail.com', 'mahi123', 'student', 1),
('Test Student', 'test@test.com', 'test123', 'student', 1),
('Demo Student', 'demo@demo.com', 'demo123', 'student', 1),
('Student User', 'student@student.com', 'student123', 'student', 1);

-- STEP 3: VERIFY ALL STUDENTS HAVE PLAIN TEXT PASSWORDS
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

-- STEP 4: COUNT STUDENTS
SELECT COUNT(*) as total_students FROM users WHERE role = 'student';

-- STEP 5: SPECIFICALLY CHECK MAHI
SELECT email, password, name, role FROM users WHERE email = 'mahi@gmail.com';

-- STEP 6: VERIFY NO BCRYPT PASSWORDS
SELECT COUNT(*) as bcrypt_count FROM users WHERE role = 'student' AND password LIKE '$2a$%';

-- STEP 7: VERIFY ALL PLAIN TEXT
SELECT COUNT(*) as plain_text_count FROM users WHERE role = 'student' AND password NOT LIKE '$2a$%';
