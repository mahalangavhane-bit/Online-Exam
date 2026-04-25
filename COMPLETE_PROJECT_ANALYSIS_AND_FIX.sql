-- =====================================================
-- COMPLETE PROJECT ANALYSIS AND FIX
-- =====================================================

-- Step 1: Check current database state
SELECT '=== CURRENT EXAMS ===' as info;
SELECT id, exam_name, subject, created_at FROM exams ORDER BY id;

SELECT '=== CURRENT QUESTIONS COUNT ===' as info;
SELECT exam_id, subject, COUNT(*) as question_count FROM questions GROUP BY exam_id;

SELECT '=== CURRENT USERS ===' as info;
SELECT id, name, email, role, selected_exam_id FROM users WHERE role = 'student';

-- Step 2: Clean up and create proper exam setup
DELETE FROM questions WHERE exam_id NOT IN (SELECT id FROM exams);

-- Create main exam if not exists
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create 4 Module Exam if not exists
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (2, '4 Module Exam', 'Advanced Excel', 60, 30, 60, NOW());

-- Step 3: Add Bootstrap questions for exam ID 1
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

-- Step 4: Add Advanced Excel questions for exam ID 2
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(2, 'Advanced Excel', 'What is the purpose of VLOOKUP function?', 'To look up values vertically', 'To look up values horizontally', 'To calculate sums', 'To create charts', 'To look up values vertically'),

(2, 'Advanced Excel', 'Which function is used to combine text from multiple cells?', 'CONCATENATE', 'SPLIT', 'JOIN', 'MERGE', 'CONCATENATE'),

(2, 'Advanced Excel', 'What is a Pivot Table used for?', 'To summarize data', 'To create charts', 'To format cells', 'To sort data', 'To summarize data'),

(2, 'Advanced Excel', 'Which function returns the current date?', 'TODAY()', 'NOW()', 'DATE()', 'CURRENT()', 'TODAY()'),

(2, 'Advanced Excel', 'What is the purpose of IF function in Excel?', 'To perform logical tests', 'To calculate averages', 'To format text', 'To create charts', 'To perform logical tests'),

(2, 'Advanced Excel', 'Which function counts cells with numbers?', 'COUNT', 'COUNTA', 'COUNTBLANK', 'COUNTIF', 'COUNT'),

(2, 'Advanced Excel', 'What is a Macro in Excel?', 'A recorded sequence of actions', 'A formula', 'A chart', 'A cell format', 'A recorded sequence of actions'),

(2, 'Advanced Excel', 'Which programming language is used for Excel Macros?', 'VBA', 'Python', 'JavaScript', 'SQL', 'VBA'),

(2, 'Advanced Excel', 'What is the purpose of Data Validation?', 'To restrict data entry', 'To format cells', 'To create charts', 'To calculate formulas', 'To restrict data entry'),

(2, 'Advanced Excel', 'Which function is used to find the rank of a value?', 'RANK.EQ', 'POSITION', 'ORDER', 'INDEX', 'RANK.EQ');

-- Step 5: Update students to have proper exam selection
UPDATE users SET selected_exam_id = 1 WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Step 6: Verify final setup
SELECT '=== FINAL SETUP VERIFICATION ===' as info;

SELECT 'EXAMS AFTER SETUP:' as info;
SELECT id, exam_name, subject, (SELECT COUNT(*) FROM questions q WHERE q.exam_id = e.id) as question_count 
FROM exams e ORDER BY id;

SELECT 'STUDENTS AFTER SETUP:' as info;
SELECT id, name, email, selected_exam_id, 
       (SELECT exam_name FROM exams WHERE id = u.selected_exam_id) as exam_name,
       (SELECT subject FROM exams WHERE id = u.selected_exam_id) as subject
FROM users u WHERE role = 'student';

SELECT 'QUESTIONS VERIFICATION:' as info;
SELECT exam_id, subject, COUNT(*) as count FROM questions GROUP BY exam_id ORDER BY exam_id;
