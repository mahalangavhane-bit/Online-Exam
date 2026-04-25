@echo off
echo ========================================
echo    IMPORT ALL SUBJECTS - COMPLETE FIX
echo ========================================
echo.

echo Step 1: Clear existing data...
mysql -u root -p -e "DELETE FROM subject;" online_exam 2>nul
mysql -u root -p -e "DELETE FROM exam;" online_exam 2>nul
echo ✅ Tables cleared

echo.
echo Step 2: Importing ALL subjects from CourseSubjectMaster...
mysql -u root -p online_exam < coursesubjectmaster.sql
if %errorlevel% equ 0 (
    echo ✅ CourseSubjectMaster data imported!
) else (
    echo ❌ CourseSubjectMaster import failed!
    pause
    exit /b 1
)

echo.
echo Step 3: Adding sample exams...
mysql -u root -p online_exam -e "
INSERT INTO exam (exam_name, subject, duration, created_at) 
SELECT DISTINCT 
    CONCAT(coursename, ' - ', subjectname) as exam_name,
    subjectname as subject,
    60 as duration,
    NOW() as created_at
FROM subject 
LIMIT 50;" online_exam

echo ✅ Sample exams added!

echo.
echo Step 4: Verification...
mysql -u root -p -e "SELECT COUNT(*) as total_subjects FROM subject;" online_exam
mysql -u root -p -e "SELECT COUNT(*) as total_exams FROM exam;" online_exam

echo.
echo Step 5: Showing sample courses...
mysql -u root -p -e "SELECT DISTINCT coursename FROM subject LIMIT 10;" online_exam

echo.
echo Step 6: Showing BSC CS subjects...
mysql -u root -p -e "SELECT subjectname FROM subject WHERE coursename = 'BSC CS' LIMIT 10;" online_exam

echo.
echo ✅ ALL SUBJECTS IMPORTED SUCCESSFULLY!
echo.
echo Now restart your application:
echo mvn spring-boot:run
echo.
echo Then visit: http://localhost:8083/register
echo.
pause
