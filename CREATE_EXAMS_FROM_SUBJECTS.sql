-- =====================================================
-- CREATE EXAMS FROM SUBJECTS - COMPLETE SOLUTION
-- =====================================================
-- जो subjects CourseSubjectMaster में हैं, उनसे exams बनाएंगे
-- Student register page पर show होंगे

-- =====================================================
-- 1. अगर existing exams delete करें (optional)
-- =====================================================
-- DELETE FROM exams WHERE id > 8;

-- =====================================================
-- 2. Subjects से Exams बनाएं
-- =====================================================

-- BSC Computer Science के सभी subjects के लिए exams
INSERT INTO exams (id, exam_name, subject, duration, subject_id, total_questions, duration_minutes, created_at) VALUES

-- Bootstrap Exam (Subject ID: 1)
(11, 'BSC CS Bootstrap Assessment', 'Bootstrap', 60, 1, 30, 30, '2024-03-20 09:00:00'),

-- Core Java Exam (Subject ID: 2)  
(12, 'BSC CS Core Java Assessment', 'Core Java', 90, 2, 40, 45, '2024-03-20 10:00:00'),

-- Python Programming Exam (Subject ID: 3)
(13, 'BSC CS Python Programming Test', 'Python Programming', 60, 3, 25, 30, '2024-03-20 11:00:00'),

-- Database Management Exam (Subject ID: 4)
(14, 'BSC CS Database Management Exam', 'Database Management', 90, 4, 35, 45, '2024-03-20 12:00:00'),

-- Web Technologies Exam (Subject ID: 5)
(15, 'BSC CS Web Technologies Quiz', 'Web Technologies', 45, 5, 20, 20, '2024-03-20 13:00:00'),

-- Data Structures Exam (Subject ID: 6)
(16, 'BSC CS Data Structures Test', 'Data Structures', 90, 6, 30, 45, '2024-03-20 14:00:00'),

-- Operating Systems Exam (Subject ID: 7)
(17, 'BSC CS Operating Systems Exam', 'Operating Systems', 120, 7, 40, 60, '2024-03-20 15:00:00'),

-- Computer Networks Exam (Subject ID: 8)
(18, 'BSC CS Computer Networks Assessment', 'Computer Networks', 90, 8, 35, 45, '2024-03-20 16:00:00'),

-- Software Engineering Exam (Subject ID: 9)
(19, 'BSC CS Software Engineering Exam', 'Software Engineering', 90, 9, 30, 45, '2024-03-20 17:00:00'),

-- Artificial Intelligence Exam (Subject ID: 10)
(20, 'BSC CS Artificial Intelligence Test', 'Artificial Intelligence', 60, 10, 25, 30, '2024-03-20 18:00:00');

-- =====================================================
-- 3. Verification Query
-- =====================================================
SELECT 'Exams created from subjects successfully!' as Status,
       COUNT(*) as Total_Exams_Created
FROM exams 
WHERE id > 8;

-- =====================================================
-- 4. सभी exams की list देखने के लिए
-- =====================================================
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    s.subjectname as subject_full_name,
    e.duration_minutes,
    e.total_questions,
    e.created_at
FROM exams e
JOIN subject s ON e.subject_id = s.id
WHERE e.id > 8
ORDER BY e.id;

-- =====================================================
-- 5. Student Register Page के लिए Sample Data
-- =====================================================
-- Additional subjects जो register page पर show हो सकें
INSERT INTO subject (id, coursename, subjectname, course_header, notes, assingment) VALUES
(11, 'BSC Computer Science', 'Mathematics', 'Foundation Course', 'Mathematical concepts for computer science', 'Solve mathematical problems'),
(12, 'BSC Computer Science', 'Digital Electronics', 'Hardware Fundamentals', 'Digital logic and circuits', 'Design digital circuits'),
(13, 'BSC Computer Science', 'Communication Skills', 'Soft Skills', 'Technical communication and presentation', 'Prepare technical presentations'),
(14, 'BSC Computer Science', 'Project Work', 'Practical Training', 'Final year project development', 'Develop complete software project'),
(15, 'BSC Computer Science', 'Industrial Training', 'Internship', 'Industry exposure and training', 'Complete industrial internship');

-- Additional exams for new subjects
INSERT INTO exams (id, exam_name, subject, duration, subject_id, total_questions, duration_minutes, created_at) VALUES
(21, 'BSC CS Mathematics Exam', 'Mathematics', 90, 11, 40, 45, '2024-03-20 19:00:00'),
(22, 'BSC CS Digital Electronics Exam', 'Digital Electronics', 90, 12, 35, 45, '2024-03-20 20:00:00'),
(23, 'BSC CS Communication Skills Test', 'Communication Skills', 60, 13, 20, 30, '2024-03-20 21:00:00'),
(24, 'BSC CS Project Work Evaluation', 'Project Work', 120, 14, 1, 60, '2024-03-20 22:00:00'),
(25, 'BSC CS Industrial Training Assessment', 'Industrial Training', 60, 15, 15, 30, '2024-03-20 23:00:00');

-- =====================================================
-- 6. Final Verification
-- =====================================================
SELECT 'Complete exam setup finished!' as Final_Status,
       (SELECT COUNT(*) FROM exams) as Total_Exams,
       (SELECT COUNT(*) FROM subject) as Total_Subjects,
       NOW() as Completion_Time;
