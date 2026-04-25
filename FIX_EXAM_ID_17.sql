-- =====================================================
-- FIX EXAM ID 17 - CREATE EXAM AND QUESTIONS
-- =====================================================

-- Check if exam ID 17 exists
SELECT * FROM exams WHERE id = 17;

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
(17, 'BOOTSTRAP', 'Bootstrap grid system has?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns'),
(17, 'BOOTSTRAP', 'Bootstrap is primarily for?', 'Mobile-first design', 'Desktop-only', 'Server-side', 'Database design', 'Mobile-first design'),
(17, 'BOOTSTRAP', 'Bootstrap latest version is?', 'Bootstrap 5', 'Bootstrap 4', 'Bootstrap 3', 'Bootstrap 2', 'Bootstrap 5'),
(17, 'BOOTSTRAP', 'Bootstrap components are?', 'Reusable UI elements', 'Database tables', 'Server functions', 'CSS variables', 'Reusable UI elements'),
(17, 'BOOTSTRAP', 'Bootstrap CDN is used for?', 'Quick inclusion', 'Database storage', 'Server deployment', 'Code compilation', 'Quick inclusion'),
(17, 'BOOTSTRAP', 'Bootstrap container class provides?', 'Fixed width layout', 'Full width layout', 'Grid system only', 'Navigation only', 'Fixed width layout');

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

-- Verify student setup
SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
WHERE u.email = 'mahi@gmail.com';
