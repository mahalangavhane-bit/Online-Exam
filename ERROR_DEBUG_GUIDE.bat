@echo off
echo =====================================================
echo EXAM START ERROR DEBUGGING GUIDE
echo =====================================================

echo.
echo STEP 1: CAPTURE THE ERROR
echo 1. Click "Start Exam" button
echo 2. Take screenshot of error message
echo 3. Note the exact error text
echo 4. Check browser URL after error
echo.

echo STEP 2: CHECK BROWSER CONSOLE
echo 1. Press F12 to open Developer Tools
echo 2. Click "Console" tab
echo 3. Clear console (click clear button)
echo 4. Click "Start Exam" button
echo 5. Look for red error messages
echo 6. Screenshot the console errors
echo.

echo STEP 3: CHECK SERVER CONSOLE
echo 1. Look at server console window
echo 2. Find "EXAM START DEBUG" section
echo 3. Look for any ERROR messages
echo 4. Note the last successful message
echo 5. Screenshot server console
echo.

echo STEP 4: RUN DATABASE CHECK
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from CAPTURE_ERROR.sql
echo 4. Check results for missing data
echo.

echo =====================================================
echo COMMON ERRORS AND SOLUTIONS:
echo =====================================================
echo.
echo ERROR: "Exam not found!"
echo SOLUTION: Exam ID doesn't exist or exam deleted
echo.
echo ERROR: "No questions found"
echo SOLUTION: No questions available for subject
echo.
echo ERROR: "User session is null"
echo SOLUTION: Student needs to login again
echo.
echo ERROR: "404 Not Found"
echo SOLUTION: URL mapping issue or wrong exam ID
echo.
echo ERROR: "500 Internal Server Error"
echo SOLUTION: Server error in exam start logic
echo.
echo ERROR: "Access Denied"
echo SOLUTION: Student doesn't have permission
echo.

echo =====================================================
echo QUICK FIXES:
echo =====================================================
echo.
echo FIX 1: Update student exam selection
echo UPDATE users SET selected_exam_id = 1 WHERE email = 'mahi@gmail.com';
echo.
echo FIX 2: Create sample questions
echo INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
echo VALUES (1, 'BOOTSTRAP', 'What is Bootstrap?', 'Framework', 'Language', 'Database', 'OS', 'Framework');
echo.
echo FIX 3: Clear student results
echo DELETE FROM results WHERE user_id = (SELECT id FROM users WHERE email = 'mahi@gmail.com');
echo.

echo =====================================================
echo TEST STEPS:
echo =====================================================
echo.
echo 1. Login as student: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Check if exam is selected
echo 4. Click "Start Exam" button
echo 5. Note exact error message
echo 6. Check browser console for errors
echo 7. Check server console for debug messages
echo.

echo =====================================================
echo PLEASE PROVIDE:
echo =====================================================
echo 1. Exact error message text
echo 2. Browser URL when error occurs
echo 3. Browser console errors (if any)
echo 4. Server console debug messages
echo 5. Screenshot of error page
echo.

pause
