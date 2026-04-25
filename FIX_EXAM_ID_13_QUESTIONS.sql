-- =====================================================
-- FIX EXAM ID 13 - ADD QUESTIONS
-- =====================================================

-- Step 1: Check if exam ID 13 exists
SELECT '=== CHECKING EXAM ID 13 ===' as info;
SELECT id, exam_name, subject, duration_minutes, total_questions 
FROM exams 
WHERE id = 13;

-- Step 2: Check current questions for exam ID 13
SELECT '=== CURRENT QUESTIONS FOR EXAM ID 13 ===' as info;
SELECT COUNT(*) as question_count 
FROM questions 
WHERE exam_id = 13;

SELECT id, subject, question_text 
FROM questions 
WHERE exam_id = 13 
LIMIT 5;

-- Step 3: Get exam details to create matching questions
SELECT '=== EXAM DETAILS ===' as info;
SELECT id, exam_name, subject 
FROM exams 
WHERE id = 13;

-- Step 4: Add sample questions for exam ID 13
-- First, get the exam details
SET @exam_id = 13;
SET @exam_name = (SELECT exam_name FROM exams WHERE id = @exam_id);
SET @exam_subject = (SELECT subject FROM exams WHERE id = @exam_id);

SELECT CONCAT('Exam Name: ', IFNULL(@exam_name, 'NOT FOUND')) as exam_info;
SELECT CONCAT('Exam Subject: ', IFNULL(@exam_subject, 'NOT FOUND')) as subject_info;

-- Step 5: Add questions based on exam subject
-- Only add if no questions exist for this exam

-- Check if questions already exist
SET @question_count = (SELECT COUNT(*) FROM questions WHERE exam_id = @exam_id);

-- Add questions only if none exist (using conditional insert)
INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
SELECT @exam_id, 
       COALESCE(@exam_subject, 'GENERAL'),
       question_text, 
       option_a, 
       option_b, 
       option_c, 
       option_d, 
       correct_answer
FROM (
    SELECT 'What is Bootstrap?' as question_text, 
           'CSS Framework' as option_a, 
           'JavaScript Library' as option_b, 
           'Database System' as option_c, 
           'Programming Language' as option_d, 
           'A' as correct_answer
    UNION ALL
    SELECT 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'C'
    UNION ALL
    SELECT 'Bootstrap grid system has how many columns?', '12 columns', '10 columns', '16 columns', '8 columns', 'A'
    UNION ALL
    SELECT 'Which class is used for responsive images in Bootstrap?', '.img-responsive', '.img-fluid', '.responsive', '.img-auto', 'B'
    UNION ALL
    SELECT 'What is the purpose of Bootstrap container class?', 'To wrap content', 'To create buttons', 'To add colors', 'To create tables', 'A'
    UNION ALL
    SELECT 'Which Bootstrap component is used for alerts?', '.alert', '.warning', '.message', '.notice', 'A'
    UNION ALL
    SELECT 'Bootstrap is primarily for?', 'Mobile-first design', 'Desktop-only', 'Server-side', 'Database design', 'A'
    UNION ALL
    SELECT 'Bootstrap latest version is?', 'Bootstrap 5', 'Bootstrap 4', 'Bootstrap 3', 'Bootstrap 2', 'A'
    UNION ALL
    SELECT 'Bootstrap components are?', 'Reusable UI elements', 'Database tables', 'Server functions', 'CSS variables', 'A'
    UNION ALL
    SELECT 'Bootstrap CDN is used for?', 'Quick inclusion', 'Database storage', 'Server deployment', 'Code compilation', 'A'
    UNION ALL
    SELECT 'What is Bootstrap navbar?', 'Navigation component', 'Button component', 'Form component', 'Table component', 'A'
    UNION ALL
    SELECT 'Bootstrap uses which CSS preprocessor?', 'Sass', 'Less', 'Stylus', 'PostCSS', 'A'
    UNION ALL
    SELECT 'Bootstrap modal is used for?', 'Pop-up dialogs', 'Navigation menus', 'Form inputs', 'Data tables', 'A'
    UNION ALL
    SELECT 'Bootstrap card component is used for?', 'Content containers', 'Navigation bars', 'Form layouts', 'Button groups', 'A'
    UNION ALL
    SELECT 'Bootstrap breakpoints are based on?', 'Screen sizes', 'Device types', 'Browser versions', 'Operating systems', 'A'
    UNION ALL
    SELECT 'What is Bootstrap carousel?', 'Image slider component', 'Navigation menu', 'Form wizard', 'Data table', 'A'
    UNION ALL
    SELECT 'Bootstrap utilities are?', 'Helper classes', 'JavaScript functions', 'Database queries', 'Server APIs', 'A'
    UNION ALL
    SELECT 'Bootstrap form controls include?', 'Input, select, textarea', 'Only input fields', 'Only buttons', 'Only checkboxes', 'A'
    UNION ALL
    SELECT 'Bootstrap spacing utilities use?', 'Margin and padding classes', 'Only margin classes', 'Only padding classes', 'Color classes', 'A'
    UNION ALL
    SELECT 'Bootstrap is licensed under?', 'MIT License', 'GPL License', 'Apache License', 'BSD License', 'A'
    UNION ALL
    SELECT 'Bootstrap requires which JavaScript library?', 'jQuery (optional in v5)', 'React', 'Angular', 'Vue', 'A'
    UNION ALL
    SELECT 'Bootstrap grid system uses?', 'Flexbox', 'Float', 'Table layout', 'Absolute positioning', 'A'
    UNION ALL
    SELECT 'Bootstrap button variants include?', 'Primary, secondary, success', 'Only primary', 'Only secondary', 'Only success', 'A'
    UNION ALL
    SELECT 'Bootstrap badges are used for?', 'Labels and counts', 'Navigation', 'Forms', 'Tables', 'A'
    UNION ALL
    SELECT 'Bootstrap dropdown requires?', 'JavaScript', 'Only CSS', 'Only HTML', 'PHP', 'A'
    UNION ALL
    SELECT 'Bootstrap tooltips are?', 'Small popover messages', 'Navigation menus', 'Form inputs', 'Data tables', 'A'
    UNION ALL
    SELECT 'Bootstrap pagination component is for?', 'Page navigation', 'Form submission', 'Data entry', 'File upload', 'A'
    UNION ALL
    SELECT 'Bootstrap breadcrumb shows?', 'Navigation hierarchy', 'Form steps', 'Data structure', 'File path', 'A'
) AS sample_questions
WHERE @question_count = 0;

-- Step 6: Update exam total_questions count
UPDATE exams 
SET total_questions = (SELECT COUNT(*) FROM questions WHERE exam_id = 13)
WHERE id = 13;

-- Step 7: Verify questions were added
SELECT '=== VERIFICATION ===' as info;
SELECT COUNT(*) as total_questions_added 
FROM questions 
WHERE exam_id = 13;

SELECT '=== SAMPLE QUESTIONS ===' as info;
SELECT id, subject, LEFT(question_text, 50) as question_preview 
FROM questions 
WHERE exam_id = 13 
LIMIT 5;

-- Step 8: Final check
SELECT '=== FINAL STATUS ===' as info;
SELECT 
    e.id as exam_id,
    e.exam_name,
    e.subject,
    e.total_questions,
    COUNT(q.id) as actual_question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 13
GROUP BY e.id, e.exam_name, e.subject, e.total_questions;

