@echo off
echo ========================================
echo    COMPLETE FIX FOR EXAMS & SUBJECTS
echo ========================================
echo.

echo Step 1: Checking MySQL...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ MySQL not found! Please install MySQL first
    pause
    exit /b 1
)
echo ✅ MySQL found

echo.
echo Step 2: Creating database if not exists...
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS online_exam;" 2>nul
if %errorlevel% equ 0 (
    echo ✅ Database ready
) else (
    echo ⚠️  Database creation failed (may already exist)
)

echo.
echo Step 3: Importing CourseSubjectMaster data...
mysql -u root -p online_exam < CourseSubjectMaster_Exam_Data.sql
if %errorlevel% equ 0 (
    echo ✅ Data imported successfully!
) else (
    echo ❌ Data import failed!
    echo Please check MySQL credentials
    pause
    exit /b 1
)

echo.
echo Step 4: Verifying data...
mysql -u root -p -e "SELECT COUNT(*) as total_courses FROM subject;" online_exam
mysql -u root -p -e "SELECT COUNT(*) as total_exams FROM exam;" online_exam

echo.
echo Step 5: Starting application...
echo Please wait for application to start...
echo.

start cmd /k "mvn spring-boot:run"

echo.
echo ✅ Application starting...
echo Please wait 30 seconds, then visit:
echo http://localhost:8083/register
echo.
echo If you still don't see exams/subjects, check:
echo 1. MySQL is running
echo 2. Database 'online_exam' has data
echo 3. Application started without errors
echo.

pause
