-- =====================================================
-- IMMEDIATE START_EXAM FIX - CREATE EXAM AND UPDATE STUDENT
-- =====================================================

-- First, check what exams exist
SELECT id, exam_name, subject FROM exams ORDER BY id;

-- Create exam if not exists (use ID 1 for simplicity)
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create simple questions for exam ID 1
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'Framework', 'Language', 'Database', 'OS', 'Framework'),
(1, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),
(1, 'BOOTSTRAP', 'Bootstrap is a?', 'Frontend Framework', 'Backend Framework', 'Database', 'OS', 'Frontend Framework'),
(1, 'BOOTSTRAP', 'Bootstrap uses?', 'HTML, CSS, JS', 'Java, Python', 'C++, C#', 'Ruby, PHP', 'HTML, CSS, JS'),
(1, 'BOOTSTRAP', 'Bootstrap grid system has?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns');

-- Update student to use exam ID 1
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com';

-- Verify setup
SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
LEFT JOIN questions q ON e.id = q.exam_id
WHERE u.email = 'mahi@gmail.com'
GROUP BY u.id, e.id;
