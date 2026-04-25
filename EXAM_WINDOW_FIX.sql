-- =====================================================
-- EXAM WINDOW FIX - CREATE EXAM ID 17 WITH QUESTIONS
-- =====================================================

-- Create exam ID 17 if not exists
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (17, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create questions for exam ID 17
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(17, 'BOOTSTRAP', 'What is Bootstrap?', 'Framework', 'Language', 'Database', 'OS', 'Framework'),
(17, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),
(17, 'BOOTSTRAP', 'Bootstrap is a?', 'Frontend Framework', 'Backend Framework', 'Database', 'OS', 'Frontend Framework'),
(17, 'BOOTSTRAP', 'Bootstrap uses?', 'HTML, CSS, JS', 'Java, Python', 'C++, C#', 'Ruby, PHP', 'HTML, CSS, JS'),
(17, 'BOOTSTRAP', 'Bootstrap grid system has?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns');

-- Update student to have exam ID 17 selected
UPDATE users 
SET selected_exam_id = 17 
WHERE email = 'mahi@gmail.com';

-- Verify exam ID 17 setup
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 17
GROUP BY e.id;
