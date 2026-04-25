-- Fix Exam-Course Mapping Issue
-- Problem: Exam names are different from course names
-- Solution: Update exam names to match course names exactly

-- Step 1: Check current exam names
SELECT 'Current exam names:' as info;
SELECT id, exam_name, subject FROM exam;

-- Step 2: Create proper exams for all courses
DELETE FROM exam;

INSERT INTO exam (exam_name, subject, duration, created_at) 
SELECT DISTINCT 
    coursename as exam_name,
    subjectname as subject,
    60 as duration,
    NOW() as created_at
FROM subject 
WHERE subjectname IS NOT NULL 
AND coursename IS NOT NULL;

-- Step 3: Verification
SELECT '=== EXAM-COURSE MAPPING FIXED ===' as status;
SELECT 'Total subjects:' as info, COUNT(*) as count FROM subject;
SELECT 'Total exams created:' as info, COUNT(*) as count FROM exam;
SELECT 'Available courses (exam names):' as info;
SELECT DISTINCT exam_name FROM exam ORDER BY exam_name;
SELECT 'Sample subjects for BSC CS:' as info;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS' ORDER BY subjectname LIMIT 10;
