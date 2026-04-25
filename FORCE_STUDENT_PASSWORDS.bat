@echo off
echo =====================================================
echo FORCING ALL STUDENT PASSWORDS TO PLAIN TEXT
echo =====================================================

echo.
echo Opening MySQL Workbench...
echo.
echo Instructions:
echo 1. Connect to 'online_exam' database
echo 2. Copy and paste the SQL from IMMEDIATE_STUDENT_FIX.sql
echo 3. Execute all queries
echo 4. Test login with mahi@gmail.com / mahi123
echo.

echo Opening file...
notepad IMMEDIATE_STUDENT_FIX.sql

echo.
echo =====================================================
echo INSTRUCTIONS:
echo =====================================================
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Copy SQL from the opened file
echo 4. Paste and execute all queries
echo 5. Test login: http://localhost:8082/login
echo 6. Use: mahi@gmail.com / mahi123
echo.
pause
