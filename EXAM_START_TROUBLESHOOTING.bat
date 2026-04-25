@echo off
echo =====================================================
echo EXAM START TROUBLESHOOTING GUIDE
echo =====================================================

echo.
echo STEP 1: Check Student Data
echo 1. Open MySQL Workbench
echo 2. Run SQL from DEBUG_EXAM_START.sql
echo 3. Verify student has selected exam
echo.

echo STEP 2: Check Exam Start URL
echo 1. Login as student (mahi@gmail.com / mahi123)
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Check if "Start Exam" button is visible
echo 4. Right-click button and "Inspect Element"
echo 5. Check the href URL
echo.

echo STEP 3: Check Browser Console
echo 1. Press F12 to open Developer Tools
echo 2. Click "Console" tab
echo 3. Click "Start Exam" button
echo 4. Look for any JavaScript errors
echo.

echo STEP 4: Check Server Logs
echo 1. Look at server console
echo 2. Look for "EXAM START DEBUG" messages
echo 3. Check for any error messages
echo.

echo STEP 5: Check Questions
echo 1. Verify questions exist for the exam
echo 2. Check subject-specific questions
echo 3. Make sure questions are not empty
echo.

echo =====================================================
echo COMMON ISSUES AND SOLUTIONS:
echo =====================================================
echo.
echo ISSUE 1: No "Start Exam" button
echo SOLUTION: Student hasn't selected exam or exam already completed
echo.
echo ISSUE 2: Button not clickable
echo SOLUTION: JavaScript error or href URL is wrong
echo.
echo ISSUE 3: Exam page not loading
echo SOLUTION: No questions available for the subject
echo.
echo ISSUE 4: Redirected to dashboard
echo SOLUTION: Exam not found or user session issue
echo.

echo =====================================================
echo QUICK TESTS:
echo =====================================================
echo.
echo Test 1: Direct URL
echo http://localhost:8083/student/exam/start/1
echo.
echo Test 2: Check Session
echo Login and immediately try exam start
echo.
echo Test 3: Different Browser
echo Try Chrome/Firefox/Edge
echo.

pause
