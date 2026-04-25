-- =====================================================
-- START_EXAM TEMPLATE FIX - CREATE EXAM AND QUESTIONS
-- =====================================================

-- Create exam if not exists
INSERT IGNORE INTO exams (exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES ('BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Get the exam ID (should be 1 or higher)
SET @exam_id = (SELECT id FROM exams WHERE exam_name = 'BSC CS' AND subject = 'BOOTSTRAP' LIMIT 1);

-- Create questions for the exam
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'BOOTSTRAP', 'What is Bootstrap?', 'Framework', 'Language', 'Database', 'OS', 'Framework'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap is a?', 'Frontend Framework', 'Backend Framework', 'Database', 'OS', 'Frontend Framework'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap uses?', 'HTML, CSS, JS', 'Java, Python', 'C++, C#', 'Ruby, PHP', 'HTML, CSS, JS'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap grid system has?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap is primarily for?', 'Mobile-first design', 'Desktop-only', 'Server-side', 'Database design', 'Mobile-first design'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap latest version is?', 'Bootstrap 5', 'Bootstrap 4', 'Bootstrap 3', 'Bootstrap 2', 'Bootstrap 5'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap components are?', 'Reusable UI elements', 'Database tables', 'Server functions', 'CSS variables', 'Reusable UI elements'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap CDN is used for?', 'Quick inclusion', 'Database storage', 'Server deployment', 'Code compilation', 'Quick inclusion'),
(@exam_id, 'BOOTSTRAP', 'Bootstrap container class provides?', 'Fixed width layout', 'Full width layout', 'Grid system only', 'Navigation only', 'Fixed width layout');

-- Update student to have selected exam
UPDATE users 
SET selected_exam_id = @exam_id 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Verify setup
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.exam_name = 'BSC CS' AND e.subject = 'BOOTSTRAP'
GROUP BY e.id;
