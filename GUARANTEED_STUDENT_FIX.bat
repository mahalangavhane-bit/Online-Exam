@echo off
echo =====================================================
echo GUARANTEED STUDENT PASSWORD FIX - PLAIN TEXT
echo =====================================================

echo.
echo This will:
echo 1. DELETE all existing student users
echo 2. CREATE new student users with PLAIN TEXT passwords
echo 3. VERIFY all passwords are plain text
echo.

echo Opening SQL file...
notepad ULTIMATE_STUDENT_FIX.sql

echo.
echo =====================================================
echo INSTRUCTIONS:
echo =====================================================
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Copy ALL SQL from ULTIMATE_STUDENT_FIX.sql
echo 4. Execute ALL queries
echo 5. Test login: mahi@gmail.com / mahi123
echo.

echo =====================================================
echo NEW STUDENT CREDENTIALS:
echo =====================================================
echo Email: mahi@gmail.com       Password: mahi123
echo Email: test@test.com        Password: test123
echo Email: demo@demo.com        Password: demo123
echo Email: student@student.com  Password: student123
echo.

pause
