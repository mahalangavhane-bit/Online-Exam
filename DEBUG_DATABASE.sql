-- Debug script to check what's in your database
SELECT '=== CURRENT DATABASE STATUS ===' as status;

SELECT 'Subject table count:' as info;
SELECT COUNT(*) as subject_count FROM subject;

SELECT 'Exam table count:' as info;
SELECT COUNT(*) as exam_count FROM exam;

SELECT 'All courses in subject table:' as info;
SELECT DISTINCT coursename FROM subject ORDER BY coursename;

SELECT 'BSC CS subjects (if exists):' as info;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS' ORDER BY subjectname;

SELECT 'Sample subjects from any course:' as info;
SELECT coursename, subjectname FROM subject ORDER BY coursename, subjectname LIMIT 20;

SELECT '=== END DEBUG ===' as status;
