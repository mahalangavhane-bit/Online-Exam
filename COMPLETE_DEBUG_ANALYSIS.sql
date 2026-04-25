-- =====================================================
-- COMPLETE DEBUG ANALYSIS - QUESTIONS NOT DISPLAYING
-- =====================================================

-- Check current database state
SELECT '=== COMPLETE DEBUG ANALYSIS ===' as info;

-- 1. Check if database and tables exist
SELECT '=== DATABASE STRUCTURE CHECK ===' as info;
SHOW DATABASES LIKE 'online_exam';
USE online_exam;
SHOW TABLES;

-- 2. Check questions table structure
SELECT '=== QUESTIONS TABLE STRUCTURE ===' as info;
DESCRIBE questions;

-- 3. Check exams table structure
SELECT '=== EXAMS TABLE STRUCTURE ===' as info;
DESCRIBE exams;

-- 4. Check users table structure
SELECT '=== USERS TABLE STRUCTURE ===' as info;
DESCRIBE users;

-- 5. Check actual data in questions table
SELECT '=== QUESTIONS DATA ANALYSIS ===' as info;
SELECT 
    COUNT(*) as total_questions,
    COUNT(DISTINCT exam_id) as distinct_exams,
    COUNT(DISTINCT subject) as distinct_subjects,
    COUNT(CASE WHEN question_text IS NULL OR question_text = '' THEN 1 END) as empty_question_text,
    COUNT(CASE WHEN option_a IS NULL OR option_a = '' THEN 1 END) as empty_option_a,
    COUNT(CASE WHEN option_b IS NULL OR option_b = '' THEN 1 END) as empty_option_b,
    COUNT(CASE WHEN option_c IS NULL OR option_c = '' THEN 1 END) as empty_option_c,
    COUNT(CASE WHEN option_d IS NULL OR option_d = '' THEN 1 END) as empty_option_d,
    COUNT(CASE WHEN correct_answer IS NULL OR correct_answer = '' THEN 1 END) as empty_correct_answer
FROM questions;

-- 6. Check specific exam ID 1 data
SELECT '=== EXAM ID 1 DATA ANALYSIS ===' as info;
SELECT 
    e.id,
    e.exam_name,
    e.subject as exam_subject,
    e.duration_minutes,
    COUNT(q.id) as question_count,
    q.subject as question_subject,
    GROUP_CONCAT(DISTINCT q.subject) as all_question_subjects
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 1
GROUP BY e.id, q.subject;

-- 7. Check actual question data for exam ID 1
SELECT '=== ACTUAL QUESTION DATA FOR EXAM 1 ===' as info;
SELECT 
    id,
    exam_id,
    subject,
    question_text,
    option_a,
    option_b,
    option_c,
    option_d,
    correct_answer,
    CASE 
        WHEN question_text IS NULL OR question_text = '' THEN 'EMPTY_QUESTION'
        WHEN option_a IS NULL OR option_a = '' THEN 'EMPTY_OPTION_A'
        WHEN option_b IS NULL OR option_b = '' THEN 'EMPTY_OPTION_B'
        WHEN option_c IS NULL OR option_c = '' THEN 'EMPTY_OPTION_C'
        WHEN option_d IS NULL OR option_d = '' THEN 'EMPTY_OPTION_D'
        WHEN correct_answer IS NULL OR correct_answer = '' THEN 'EMPTY_CORRECT_ANSWER'
        ELSE 'VALID'
    END as data_status
FROM questions 
WHERE exam_id = 1 
ORDER BY id
LIMIT 10;

-- 8. Check student assignment
SELECT '=== STUDENT ASSIGNMENT ANALYSIS ===' as info;
SELECT 
    u.id,
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject as exam_subject,
    CASE 
        WHEN u.selected_exam_id IS NULL THEN 'NO_EXAM_ASSIGNED'
        WHEN u.selected_exam_id = 0 THEN 'INVALID_EXAM_ID'
        WHEN e.id IS NULL THEN 'EXAM_NOT_FOUND'
        ELSE 'VALID_ASSIGNMENT'
    END as assignment_status
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
WHERE u.email = 'mahi@gmail.com';

-- 9. Check for JPA mapping issues
SELECT '=== JPA MAPPING ANALYSIS ===' as info;
SELECT 
    'questions' as table_name,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT,
    COLUMN_KEY,
    CASE 
        WHEN COLUMN_NAME = 'exam_id' THEN 'FOREIGN_KEY_TO_EXAMS'
        WHEN COLUMN_NAME = 'question_text' THEN 'MAPS_TO_questionText'
        WHEN COLUMN_NAME = 'option_a' THEN 'MAPS_TO_optionA'
        WHEN COLUMN_NAME = 'option_b' THEN 'MAPS_TO_optionB'
        WHEN COLUMN_NAME = 'option_c' THEN 'MAPS_TO_optionC'
        WHEN COLUMN_NAME = 'option_d' THEN 'MAPS_TO_optionD'
        WHEN COLUMN_NAME = 'correct_answer' THEN 'MAPS_TO_correctAnswer'
        WHEN COLUMN_NAME = 'subject' THEN 'MAPS_TO_subject'
        ELSE 'UNKNOWN_MAPPING'
    END as jpa_mapping
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'online_exam' AND TABLE_NAME = 'questions'
ORDER BY ORDINAL_POSITION;

-- 10. Create comprehensive test data
SELECT '=== CREATING COMPREHENSIVE TEST DATA ===' as info;

-- Clean existing data
DELETE FROM questions WHERE exam_id = 1;
DELETE FROM exams WHERE id = 1;

-- Create exam with all required fields
INSERT INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create questions with complete data
INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'CSS Framework', 'JavaScript Library', 'Database System', 'Programming Language', 'CSS Framework'),

(1, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),

(1, 'BOOTSTRAP', 'Bootstrap grid system has how many columns?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns'),

(1, 'BOOTSTRAP', 'Which class is used for responsive images?', '.img-fluid', '.img-responsive', '.responsive', '.img-auto', '.img-fluid'),

(1, 'BOOTSTRAP', 'What is Bootstrap container?', 'A container for content', 'A button style', 'A navigation menu', 'A table design', 'A container for content'),

(1, 'BOOTSTRAP', 'Which Bootstrap component is used for alerts?', '.alert', '.warning', '.message', '.notice', '.alert'),

(1, 'BOOTSTRAP', 'What is Bootstrap Jumbotron?', 'A large box for showcasing content', 'A navigation menu', 'A button style', 'A table design', 'A large box for showcasing content'),

(1, 'BOOTSTRAP', 'Which class is used for primary buttons?', '.btn-primary', '.btn-main', '.btn-blue', '.btn-important', '.btn-primary'),

(1, 'BOOTSTRAP', 'What is Bootstrap Carousel?', 'A slideshow component', 'A navigation menu', 'A form element', 'A table design', 'A slideshow component'),

(1, 'BOOTSTRAP', 'Which class is used for responsive tables?', '.table-responsive', '.table-mobile', '.responsive-table', '.mobile-table', '.table-responsive'),

(1, 'BOOTSTRAP', 'What is Bootstrap Modal?', 'A popup dialog', 'A navigation menu', 'A button style', 'A table design', 'A popup dialog'),

(1, 'BOOTSTRAP', 'Bootstrap uses which CSS preprocessor?', 'Sass', 'Less', 'Stylus', 'PostCSS', 'Sass'),

(1, 'BOOTSTRAP', 'Which Bootstrap version introduced flexbox utilities?', 'Bootstrap 4', 'Bootstrap 3', 'Bootstrap 5', 'Bootstrap 2', 'Bootstrap 4'),

(1, 'BOOTSTRAP', 'What is Bootstrap Navbar?', 'A navigation header', 'A button style', 'A form element', 'A table design', 'A navigation header'),

(1, 'BOOTSTRAP', 'Which class is used for centering text?', '.text-center', '.text-middle', '.text-align-center', '.center-text', '.text-center'),

(1, 'BOOTSTRAP', 'What is Bootstrap Grid System?', 'A responsive layout system', 'A button style', 'A navigation menu', 'A table design', 'A responsive layout system'),

(1, 'BOOTSTRAP', 'Which class is used for spacing?', '.m-3, .p-2', '.spacing', '.gap', '.margin-padding', '.m-3, .p-2'),

(1, 'BOOTSTRAP', 'What is Bootstrap Form?', 'A structured input interface', 'A button style', 'A navigation menu', 'A table design', 'A structured input interface'),

(1, 'BOOTSTRAP', 'Which class is used for cards?', '.card', '.box', '.panel', '.container', '.card'),

(1, 'BOOTSTRAP', 'What is Bootstrap Badge?', 'A small indicator or label', 'A button style', 'A navigation menu', 'A table design', 'A small indicator or label'),

(1, 'BOOTSTRAP', 'Which class is used for progress bars?', '.progress', '.bar', '.loading', '.status', '.progress'),

(1, 'BOOTSTRAP', 'What is Bootstrap Collapse?', 'A show/hide component', 'A button style', 'A navigation menu', 'A table design', 'A show/hide component'),

(1, 'BOOTSTRAP', 'Which class is used for dropdowns?', '.dropdown', '.menu', '.select', '.list', '.dropdown'),

(1, 'BOOTSTRAP', 'What is Bootstrap Tooltip?', 'A small popup with information', 'A button style', 'A navigation menu', 'A table design', 'A small popup with information'),

(1, 'BOOTSTRAP', 'Which class is used for pagination?', '.pagination', '.pages', '.navigation', '.page-links', '.pagination'),

(1, 'BOOTSTRAP', 'What is Bootstrap List Group?', 'A flexible component for displaying lists', 'A button style', 'A navigation menu', 'A table design', 'A flexible component for displaying lists'),

(1, 'BOOTSTRAP', 'Which class is used for breadcrumbs?', '.breadcrumb', '.navigation', '.path', '.trail', '.breadcrumb'),

(1, 'BOOTSTRAP', 'What is Bootstrap Media Object?', 'A component for aligning media with content', 'A button style', 'A navigation menu', 'A table design', 'A component for aligning media with content'),

(1, 'BOOTSTRAP', 'Which class is used for embedding videos?', '.embed-responsive', '.video', '.media', '.responsive-video', '.embed-responsive'),

(1, 'BOOTSTRAP', 'What is Bootstrap Scrollspy?', 'A navigation component that automatically updates', 'A button style', 'A navigation menu', 'A table design', 'A navigation component that automatically updates'),

(1, 'BOOTSTRAP', 'Which class is used for floating elements?', '.float-start, .float-end', '.left, .right', '.align-left, .align-right', '.position-left, .position-right', '.float-start, .float-end'),

(1, 'BOOTSTRAP', 'What is Bootstrap Offcanvas?', 'A sidebar component that slides in from edge', 'A button style', 'A navigation menu', 'A table design', 'A sidebar component that slides in from the edge');

-- Update student assignment
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Final comprehensive verification
SELECT '=== FINAL COMPREHENSIVE VERIFICATION ===' as info;

-- Verify exam data
SELECT 
    e.id,
    e.exam_name,
    e.subject as exam_subject,
    e.duration_minutes,
    'EXAM_DATA' as data_type
FROM exams e
WHERE e.id = 1;

-- Verify question data
SELECT 
    COUNT(*) as total_questions,
    COUNT(CASE WHEN question_text IS NOT NULL AND question_text != '' THEN 1 END) as valid_questions,
    COUNT(CASE WHEN option_a IS NOT NULL AND option_a != '' THEN 1 END) as valid_option_a,
    COUNT(CASE WHEN option_b IS NOT NULL AND option_b != '' THEN 1 END) as valid_option_b,
    COUNT(CASE WHEN option_c IS NOT NULL AND option_c != '' THEN 1 END) as valid_option_c,
    COUNT(CASE WHEN option_d IS NOT NULL AND option_d != '' THEN 1 END) as valid_option_d,
    COUNT(CASE WHEN correct_answer IS NOT NULL AND correct_answer != '' THEN 1 END) as valid_correct_answer,
    'QUESTION_DATA' as data_type
FROM questions 
WHERE exam_id = 1;

-- Verify student assignment
SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    (SELECT exam_name FROM exams WHERE id = u.selected_exam_id) as assigned_exam,
    (SELECT subject FROM exams WHERE id = u.selected_exam_id) as assigned_subject,
    'STUDENT_ASSIGNMENT' as data_type
FROM users u
WHERE u.email = 'mahi@gmail.com';

-- Test query that repository uses
SELECT '=== REPOSITORY QUERY SIMULATION ===' as info;
SELECT 
    q.id,
    q.exam_id,
    q.subject,
    q.question_text,
    q.option_a,
    q.option_b,
    q.option_c,
    q.option_d,
    q.correct_answer
FROM questions q
WHERE q.exam_id = 1
ORDER BY q.id
LIMIT 5;

-- Test subject-based query
SELECT '=== SUBJECT-BASED QUERY SIMULATION ===' as info;
SELECT 
    COUNT(*) as questions_with_subject_bootstrap
FROM questions q
WHERE q.exam_id = 1 AND q.subject = 'BOOTSTRAP';

SELECT '=== DEBUG ANALYSIS COMPLETE ===' as info;
