-- =====================================================
-- ERROR 500 IMMEDIATE FIX - CREATE EXAM AND QUESTIONS
-- =====================================================

-- Check current state
SELECT '=== CURRENT STATE ===' as info;
SELECT COUNT(*) as total_exams FROM exams;
SELECT COUNT(*) as total_questions FROM questions;

-- Create exam if not exists (use ID 1 for simplicity)
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create questions for exam ID 1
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

-- Update student to use exam ID 1
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Verify setup
SELECT '=== VERIFICATION ===' as info;

SELECT 
    e.id,
    e.exam_name,
    e.subject,
    e.duration_minutes,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 1
GROUP BY e.id;

SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    (SELECT exam_name FROM exams WHERE id = u.selected_exam_id) as exam_name,
    (SELECT subject FROM exams WHERE id = u.selected_exam_id) as subject
FROM users u
WHERE u.email = 'mahi@gmail.com';

-- Show sample questions
SELECT 
    id,
    question_text,
    option_a,
    option_b,
    option_c,
    option_d,
    correct_answer
FROM questions 
WHERE exam_id = 1 
LIMIT 3;
