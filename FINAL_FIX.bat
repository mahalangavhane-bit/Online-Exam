@echo off
echo ========================================
echo    FINAL FIX - ALL SUBJECTS & EXAMS
echo ========================================
echo.

echo Step 1: Check current database status...
mysql -u root -p -e "SELECT COUNT(*) as current_subjects FROM subject;" online_exam 2>nul
mysql -u root -p -e "SELECT COUNT(*) as current_exams FROM exam;" online_exam 2>nul

echo.
echo Step 2: Clear all existing data...
mysql -u root -p -e "DELETE FROM subject;" online_exam 2>nul
mysql -u root -p -e "DELETE FROM exam;" online_exam 2>nul
echo ✅ Tables cleared

echo.
echo Step 3: Import ALL subjects from original file...
mysql -u root -p online_exam < coursesubjectmaster.sql
if %errorlevel% neq 0 (
    echo ❌ FAILED to import coursesubjectmaster.sql
    echo Trying alternative import...
    mysql -u root -p online_exam < import_all_subjects.sql
    if %errorlevel% neq 0 (
        echo ❌ BOTH imports failed!
        echo Please check MySQL connection and try manual import
        pause
        exit /b 1
    )
)
echo ✅ Subjects imported!

echo.
echo Step 4: Create exams for each subject...
mysql -u root -p online_exam -e "
INSERT INTO exam (exam_name, subject, duration, created_at) 
SELECT DISTINCT 
    CONCAT(coursename, ' - ', subjectname) as exam_name,
    subjectname as subject,
    60 as duration,
    NOW() as created_at
FROM subject 
WHERE subjectname IS NOT NULL 
AND coursename IS NOT NULL;" online_exam

echo ✅ Exams created!

echo.
echo Step 5: Final verification...
echo Total subjects now:
mysql -u root -p -e "SELECT COUNT(*) as total_subjects FROM subject;" online_exam

echo Total exams now:
mysql -u root -p -e "SELECT COUNT(*) as total_exams FROM exam;" online_exam

echo Sample courses:
mysql -u root -p -e "SELECT DISTINCT coursename FROM subject LIMIT 10;" online_exam

echo BSC CS subjects:
mysql -u root -p -e "SELECT subjectname FROM subject WHERE coursename = 'BSC CS' LIMIT 10;" online_exam

echo.
echo ✅ ALL DONE! Now restart your application:
echo.
echo 1. Stop current application (Ctrl+C)
echo 2. Run: mvn spring-boot:run
echo 3. Visit: http://localhost:8083/register
echo.
echo You should see many courses and subjects now!
echo.
pause
