-- =====================================================
-- CHECK BOOTSTRAP QUESTIONS FOR BSC CS EXAM
-- =====================================================

-- 1. Check total Bootstrap questions for BSC CS
SELECT 
    'Bootstrap Questions Count' as check_type,
    COUNT(*) as count
FROM questions q 
JOIN exams e ON q.exam_id = e.id 
WHERE e.exam_name LIKE '%BSC CS%' AND q.subject = 'BOOTSTRAP';

-- 2. Check Bootstrap questions details (first 5)
SELECT 
    'Bootstrap Questions Sample' as check_type,
    q.question_text,
    q.option_a,
    q.option_b,
    q.option_c,
    q.option_d,
    q.correct_answer
FROM questions q 
JOIN exams e ON q.exam_id = e.id 
WHERE e.exam_name LIKE '%BSC CS%' AND q.subject = 'BOOTSTRAP'
LIMIT 5;

-- 3. Check all subjects for BSC CS
SELECT 
    'All BSC CS Subjects' as check_type,
    q.subject,
    COUNT(*) as question_count
FROM questions q 
JOIN exams e ON q.exam_id = e.id 
WHERE e.exam_name LIKE '%BSC CS%' 
GROUP BY q.subject
ORDER BY q.subject;

-- 4. Check if Bootstrap subject exists in subject table
SELECT 
    'Bootstrap Subject in Subject Table' as check_type,
    subjectname,
    coursename
FROM subject 
WHERE subjectname = 'BOOTSTRAP' AND coursename = 'BSC CS';

-- 5. Check exam details for BSC CS
SELECT 
    'BSC CS Exam Details' as check_type,
    e.id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as total_questions
FROM exams e 
LEFT JOIN questions q ON e.id = q.exam_id 
WHERE e.exam_name LIKE '%BSC CS%'
GROUP BY e.id, e.exam_name, e.subject;
