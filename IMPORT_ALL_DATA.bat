@echo off
echo ========================================
echo IMPORT ALL COURSESUBJECTMASTER DATA
echo ========================================
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL command not found!
    echo Please install MySQL or add it to PATH
    echo.
    echo Alternative: Use MySQL Workbench or phpMyAdmin
    pause
    exit /b 1
)

echo MySQL found. Proceeding with data import...
echo.

REM Import all CourseSubjectMaster data
echo Importing all CourseSubjectMaster data...
mysql -u root -p online_exam < Import_All_CourseSubjectMaster_Data.sql

if %errorlevel% equ 0 (
    echo.
    echo ✅ SUCCESS: All CourseSubjectMaster data imported!
    echo.
    echo 📊 Data Summary:
    mysql -u root -p online_exam -e "SELECT 'Total subjects:' as info, COUNT(*) as count FROM subject; SELECT 'Total exams:' as info, COUNT(*) as count FROM exam; SELECT DISTINCT coursename FROM subject ORDER BY coursename;"
    echo.
    echo 🚀 Now restart your application:
    echo    mvn spring-boot:run
    echo.
    echo 📝 Test your registration form:
    echo    http://localhost:8083/register
    echo.
    echo 🎯 You should see ALL courses and subjects from CourseSubjectMaster!
) else (
    echo.
    echo ❌ ERROR: Import failed!
    echo Please check:
    echo 1. MySQL is running
    echo 2. Database 'online_exam' exists
    echo 3. Username/password is correct
    echo.
    echo Alternative: Run Import_All_CourseSubjectMaster_Data.sql in MySQL Workbench
)

pause
