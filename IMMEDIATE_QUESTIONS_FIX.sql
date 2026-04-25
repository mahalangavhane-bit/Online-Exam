-- =====================================================
-- IMMEDIATE QUESTIONS FIX - QUICK SOLUTION
-- =====================================================

-- Clean and recreate data
DELETE FROM questions WHERE exam_id = 1;
DELETE FROM exams WHERE id = 1;

-- Create exam
INSERT INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create 5 simple questions for testing
INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'CSS Framework', 'JavaScript Library', 'Database', 'Programming', 'CSS Framework'),

(1, 'BOOTSTRAP', 'Who developed Bootstrap?', 'Google', 'Twitter', 'Facebook', 'Microsoft', 'Twitter'),

(1, 'BOOTSTRAP', 'How many columns in Bootstrap grid?', '12', '10', '16', '8', '12'),

(1, 'BOOTSTRAP', 'Which class for responsive images?', '.img-fluid', '.img-responsive', '.responsive', '.img-auto', '.img-fluid'),

(1, 'BOOTSTRAP', 'What is Bootstrap container?', 'Content container', 'Button style', 'Navigation menu', 'Table design', 'Content container');

-- Verify
SELECT '=== VERIFICATION ===' as info;
SELECT COUNT(*) as question_count FROM questions WHERE exam_id = 1;
SELECT * FROM questions WHERE exam_id = 1;
