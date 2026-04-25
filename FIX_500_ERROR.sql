-- =====================================================
-- FIX 500 INTERNAL SERVER ERROR - EXAM START
-- =====================================================

-- Check if student has selected exam
SELECT 
    u.id as user_id,
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject,
    e.id as exam_id
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
WHERE u.role = 'student' AND u.email LIKE '%mahi%';

-- Check if exam exists
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 1
GROUP BY e.id, e.exam_name, e.subject;

-- Create exam if not exists
INSERT IGNORE INTO exams (exam_name, subject, duration, total_questions, duration_minutes)
VALUES ('BSC CS', 'BOOTSTRAP', 30, 30, 30);

-- Create sample questions if not exists
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'Framework', 'Language', 'Database', 'OS', 'Framework'),
(1, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),
(1, 'BOOTSTRAP', 'Bootstrap is a?', 'Frontend Framework', 'Backend Framework', 'Database', 'OS', 'Frontend Framework'),
(1, 'BOOTSTRAP', 'Bootstrap uses?', 'HTML, CSS, JS', 'Java, Python', 'C++, C#', 'Ruby, PHP', 'HTML, CSS, JS'),
(1, 'BOOTSTRAP', 'Bootstrap grid system has?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns');

-- Update student to have selected exam
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Verify final setup
SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as available_questions
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
LEFT JOIN questions q ON e.id = q.exam_id
WHERE u.email = 'mahi@gmail.com'
GROUP BY u.id, e.id;
