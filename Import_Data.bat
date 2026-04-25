@echo off
echo Importing CourseSubjectMaster Data...
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo MySQL is not installed or not in PATH
    echo Please install MySQL or add it to PATH
    pause
    exit /b 1
)

echo Found MySQL, importing data...

REM Import the main data file
mysql -u root -p online_exam < CourseSubjectMaster_Exam_Data.sql

if %errorlevel% equ 0 (
    echo.
    echo ✅ Data imported successfully!
    echo.
    echo Now you can start your application with:
    echo mvn spring-boot:run
) else (
    echo.
    echo ❌ Error importing data!
    echo Please check:
    echo 1. MySQL is running
    echo 2. Database "online_exam" exists
    echo 3. MySQL username/password is correct
)

echo.
pause
