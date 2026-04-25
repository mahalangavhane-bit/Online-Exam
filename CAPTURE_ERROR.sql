-- =====================================================
-- CAPTURE EXAM START ERROR - CHECK DATABASE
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

-- Check if student already completed exam
SELECT 
    u.name,
    u.email,
    r.exam_date,
    r.status,
    e.exam_name,
    e.subject
FROM users u
LEFT JOIN results r ON u.id = r.user_id
LEFT JOIN exams e ON r.exam_id = e.id
WHERE u.role = 'student' AND u.email LIKE '%mahi%';

-- Check questions for specific subject
SELECT 
    q.id,
    q.question_text,
    q.subject,
    e.exam_name
FROM questions q
JOIN exams e ON q.exam_id = e.id
WHERE e.id = 1 AND q.subject = 'BOOTSTRAP'
LIMIT 5;
