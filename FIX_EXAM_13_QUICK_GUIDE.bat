@echo off
echo =====================================================
echo FIX EXAM ID 13 - NO QUESTIONS FOUND
echo =====================================================
echo.
echo PROBLEM:
echo - Exam ID 13 exists but has no questions
echo - Error: "No questions found for this exam!"
echo.
echo =====================================================
echo SOLUTION OPTIONS:
echo =====================================================
echo.
echo OPTION 1: Run SQL File (Recommended)
echo 1. Open MySQL Workbench
echo 2. Connect to your database
echo 3. Open file: FIX_EXAM_ID_13_QUESTIONS.sql
echo 4. Run the SQL script
echo 5. It will add 30 sample questions to exam ID 13
echo.
echo OPTION 2: Add Questions via Admin Panel
echo 1. Login as admin: http://localhost:8083/admin/login
echo 2. Go to: Add Questions
echo 3. Select Exam ID 13
echo 4. Add questions one by one or upload PDF
echo.
echo OPTION 3: Check Database Directly
echo 1. Run this SQL to check exam:
echo    SELECT * FROM exams WHERE id = 13;
echo 2. Run this SQL to check questions:
echo    SELECT COUNT(*) FROM questions WHERE exam_id = 13;
echo 3. If count is 0, run FIX_EXAM_ID_13_QUESTIONS.sql
echo.
echo =====================================================
echo AFTER FIXING:
echo =====================================================
echo 1. Restart your Spring Boot application
echo 2. Login as student
echo 3. Click "Start Exam" button
echo 4. Questions should now display
echo.
echo =====================================================
echo OPENING SQL FILE...
echo =====================================================
notepad FIX_EXAM_ID_13_QUESTIONS.sql
echo.
pause

