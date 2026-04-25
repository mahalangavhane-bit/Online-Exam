-- =====================================================
-- Fix Exam Course Mapping Issue
-- This will update exam table to use proper course names from subject table
-- =====================================================

-- Update exam table to use proper course names from subject table
UPDATE exam e 
SET e.subject = (
    SELECT csm.subjectname 
    FROM subject csm 
    WHERE csm.coursename = 
        CASE 
            WHEN e.exam_name LIKE '%BSC CS%' THEN 'BSC CS'
            WHEN e.exam_name LIKE '%BSC IT%' THEN 'BSC IT'
            WHEN e.exam_name LIKE '%BCA%' THEN 'BCA'
            WHEN e.exam_name LIKE '%BSC DATA SCIENCE%' THEN 'BSC DATA SCIENCE'
            WHEN e.exam_name LIKE '%GRAPHIC DESIGNING%' THEN 'GRAPHIC DESIGNING'
            WHEN e.exam_name LIKE '%ANIMATION%' THEN 'ANIMATION & VFX Combined Program'
            WHEN e.exam_name LIKE '%WEB DESIGNING%' THEN 'WEB DESIGNING'
            WHEN e.exam_name LIKE '%UI & UX%' THEN 'UI & UX'
            WHEN e.exam_name LIKE '%MOTION GRAPHICS%' THEN 'MOTION GRAPHICS'
            WHEN e.exam_name LIKE '%DATA SCIENCE%' THEN 'Data Science (DS)'
            WHEN e.exam_name LIKE '%DIGITAL MARKETING%' THEN 'DIGITAL MARKETING'
            WHEN e.exam_name LIKE '%CAD%' THEN 'DIPLOMA IN CONSTRUCTION & INTERIOR DESIGNING'
            WHEN e.exam_name LIKE '%ADVANCED DIPLOMA%' THEN 'Advanced Diploma Software Engineering'
            WHEN e.exam_name LIKE '%ICSE%' THEN 'ICSE'
            WHEN e.exam_name LIKE '%FULL STACK%' THEN 'Full Stack Web Development'
            WHEN e.exam_name LIKE '%CYBER SECURITY%' THEN 'Cyber Security'
            WHEN e.exam_name LIKE '%PYTHON%' THEN 'PYTHON'
            WHEN e.exam_name LIKE '%SQL%' THEN 'SQL'
            WHEN e.exam_name LIKE '%PHOTOSHOP%' THEN 'GRAPHIC DESIGNING'
            ELSE e.exam_name
        END
    LIMIT 1
)
WHERE e.exam_name LIKE '%BSC CS%' 
   OR e.exam_name LIKE '%BSC IT%'
   OR e.exam_name LIKE '%BCA%'
   OR e.exam_name LIKE '%BSC DATA SCIENCE%'
   OR e.exam_name LIKE '%GRAPHIC DESIGNING%'
   OR e.exam_name LIKE '%ANIMATION%'
   OR e.exam_name LIKE '%WEB DESIGNING%'
   OR e.exam_name LIKE '%UI & UX%'
   OR e.exam_name LIKE '%MOTION GRAPHICS%'
   OR e.exam_name LIKE '%DATA SCIENCE%'
   OR e.exam_name LIKE '%DIGITAL MARKETING%'
   OR e.exam_name LIKE '%CAD%'
   OR e.exam_name LIKE '%ADVANCED DIPLOMA%'
   OR e.exam_name LIKE '%ICSE%'
   OR e.exam_name LIKE '%FULL STACK%'
   OR e.exam_name LIKE '%CYBER SECURITY%'
   OR e.exam_name LIKE '%PYTHON%'
   OR e.exam_name LIKE '%SQL%'
   OR e.exam_name LIKE '%PHOTOSHOP%';

-- Alternative: Create proper exam entries with correct course names
INSERT IGNORE INTO exam (exam_name, subject, duration, exam_date, created_at)
SELECT 
    CONCAT(csm.coursename, ' - ', csm.subjectname, ' Exam') as exam_name,
    csm.subjectname as subject,
    60 as duration,
    NOW() as exam_date,
    NOW() as created_at
FROM subject csm
WHERE csm.coursename IN (
    'BSC CS', 'BSC IT', 'BCA', 'BSC DATA SCIENCE',
    'GRAPHIC DESIGNING', 'ANIMATION & VFX Combined Program',
    'WEB DESIGNING', 'UI & UX', 'MOTION GRAPHICS',
    'Data Science (DS)', 'DIGITAL MARKETING',
    'Advanced Diploma Software Engineering', 'ICSE',
    'Full Stack Web Development', 'Cyber Security'
)
AND NOT EXISTS (
    SELECT 1 FROM exam e 
    WHERE e.exam_name = CONCAT(csm.coursename, ' - ', csm.subjectname, ' Exam')
    AND e.subject = csm.subjectname
)
LIMIT 50;

-- Update existing exams to have proper subjects
UPDATE exam e 
SET e.subject = (
    SELECT csm.subjectname 
    FROM subject csm 
    WHERE csm.coursename = 
        CASE 
            WHEN e.exam_name LIKE '%BSC CS%' THEN 'BSC CS'
            WHEN e.exam_name LIKE '%BSC IT%' THEN 'BSC IT'
            WHEN e.exam_name LIKE '%BCA%' THEN 'BCA'
            WHEN e.exam_name LIKE '%BSC DATA SCIENCE%' THEN 'BSC DATA SCIENCE'
            WHEN e.exam_name LIKE '%GRAPHIC DESIGNING%' THEN 'GRAPHIC DESIGNING'
            WHEN e.exam_name LIKE '%ANIMATION%' THEN 'ANIMATION & VFX Combined Program'
            WHEN e.exam_name LIKE '%WEB DESIGNING%' THEN 'WEB DESIGNING'
            WHEN e.exam_name LIKE '%UI & UX%' THEN 'UI & UX'
            WHEN e.exam_name LIKE '%MOTION GRAPHICS%' THEN 'MOTION GRAPHICS'
            WHEN e.exam_name LIKE '%DATA SCIENCE%' THEN 'Data Science (DS)'
            WHEN e.exam_name LIKE '%DIGITAL MARKETING%' THEN 'DIGITAL MARKETING'
            WHEN e.exam_name LIKE '%CAD%' THEN 'DIPLOMA IN CONSTRUCTION & INTERIOR DESIGNING'
            WHEN e.exam_name LIKE '%ADVANCED DIPLOMA%' THEN 'Advanced Diploma Software Engineering'
            WHEN e.exam_name LIKE '%ICSE%' THEN 'ICSE'
            WHEN e.exam_name LIKE '%FULL STACK%' THEN 'Full Stack Web Development'
            WHEN e.exam_name LIKE '%CYBER SECURITY%' THEN 'Cyber Security'
            WHEN e.exam_name LIKE '%PYTHON%' THEN 'PYTHON'
            WHEN e.exam_name LIKE '%SQL%' THEN 'SQL'
            WHEN e.exam_name LIKE '%PHOTOSHOP%' THEN 'GRAPHIC DESIGNING'
            ELSE e.exam_name
        END
    LIMIT 1
)
WHERE e.subject IS NULL OR e.subject = '';

-- Show results
SELECT 'Exam Table Updated' as status;
SELECT COUNT(*) as total_exams FROM exam;
SELECT DISTINCT exam_name FROM exam WHERE exam_name LIKE '%BSC CS%' LIMIT 5;
SELECT DISTINCT subject FROM exam WHERE exam_name LIKE '%BSC CS%' LIMIT 5;
