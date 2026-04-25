-- =====================================================
-- IMMEDIATE QUESTIONS DISPLAY FIX
-- =====================================================

-- Step 1: Check current state
SELECT '=== CURRENT STATE ===' as info;
SELECT COUNT(*) as total_exams FROM exams;
SELECT COUNT(*) as total_questions FROM questions;
SELECT COUNT(*) as total_students FROM users WHERE role = 'student';

-- Step 2: Check student selection
SELECT '=== STUDENT SELECTION ===' as info;
SELECT id, name, email, selected_exam_id FROM users WHERE email = 'mahi@gmail.com';

-- Step 3: Check if selected exam exists
SELECT '=== SELECTED EXAM ===' as info;
SELECT e.id, e.exam_name, e.subject, COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = (SELECT selected_exam_id FROM users WHERE email = 'mahi@gmail.com')
GROUP BY e.id;

-- Step 4: Create exam if it doesn't exist
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Step 5: Add questions if they don't exist
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'CSS Framework', 'JavaScript Library', 'Database System', 'Programming Language', 'CSS Framework'),

(1, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),

(1, 'BOOTSTRAP', 'Bootstrap grid system has how many columns?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns'),

(1, 'BOOTSTRAP', 'Which class is used for responsive images in Bootstrap?', '.img-responsive', '.img-fluid', '.responsive', '.img-auto', '.img-fluid'),

(1, 'BOOTSTRAP', 'What is the purpose of Bootstrap container class?', 'To wrap content', 'To create buttons', 'To add colors', 'To create tables', 'To wrap content'),

(1, 'BOOTSTRAP', 'Which Bootstrap component is used for alerts?', '.alert', '.warning', '.message', '.notice', '.alert'),

(1, 'BOOTSTRAP', 'What is Bootstrap Jumbotron?', 'A large box for showcasing content', 'A navigation menu', 'A button style', 'A table design', 'A large box for showcasing content'),

(1, 'BOOTSTRAP', 'Which class is used for primary buttons in Bootstrap?', '.btn-primary', '.btn-main', '.btn-blue', '.btn-important', '.btn-primary'),

(1, 'BOOTSTRAP', 'What is Bootstrap Carousel?', 'A slideshow component', 'A navigation menu', 'A form element', 'A table design', 'A slideshow component'),

(1, 'BOOTSTRAP', 'Which class is used for responsive tables in Bootstrap?', '.table-responsive', '.table-mobile', '.responsive-table', '.mobile-table', '.table-responsive');

-- Step 6: Force update student to use exam ID 1
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com';

-- Step 7: Verify final setup
SELECT '=== FINAL VERIFICATION ===' as info;

SELECT 'EXAM SETUP:' as info;
SELECT id, exam_name, subject FROM exams WHERE id = 1;

SELECT 'QUESTIONS COUNT:' as info;
SELECT COUNT(*) as question_count FROM questions WHERE exam_id = 1;

SELECT 'STUDENT SETUP:' as info;
SELECT id, name, email, selected_exam_id FROM users WHERE email = 'mahi@gmail.com';

SELECT 'SAMPLE QUESTIONS:' as info;
SELECT id, question_text, option_a, option_b, option_c, option_d, correct_answer 
FROM questions WHERE exam_id = 1 LIMIT 3;
