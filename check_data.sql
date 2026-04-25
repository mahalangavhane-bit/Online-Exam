-- Check if data exists in database
SELECT 'Checking subject table...' as status;
SELECT COUNT(*) as total_subjects FROM subject;

SELECT 'First 5 courses:' as status;
SELECT DISTINCT coursename FROM subject LIMIT 5;

SELECT 'BSC CS subjects:' as status;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS' LIMIT 10;

SELECT 'Checking exam table...' as status;
SELECT COUNT(*) as total_exams FROM exam;

SELECT 'First 5 exams:' as status;
SELECT DISTINCT exam_name FROM exam LIMIT 5;
