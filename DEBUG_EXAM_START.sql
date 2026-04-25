-- =====================================================
-- DEBUG EXAM START - CHECK STUDENT DATA
-- =====================================================

-- Check if student has selected exam
SELECT 
    u.id,
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
WHERE u.role = 'student' AND u.email LIKE '%mahi%';

-- Check if student has questions available
SELECT 
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.exam_name = 'BSC CS'
GROUP BY e.exam_name, e.subject;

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
