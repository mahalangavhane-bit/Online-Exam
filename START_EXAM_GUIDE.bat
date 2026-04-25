@echo off
echo =====================================================
echo START EXAM PAGE - COMPLETE SOLUTION
echo =====================================================

echo.
echo YOUR REQUIREMENT:
echo - When you click "Start Exam" button
echo - Start exam page should show
echo - Should see exam questions
echo - Should be able to take exam
echo.

echo =====================================================
echo CURRENT SETUP:
echo =====================================================
echo.
echo 1. StudentController.java has startExam method
echo 2. Returns "exam_simple" template
echo 3. exam_simple.html exists with questions
echo 4. Need database data for exam
echo.

echo =====================================================
echo WHAT NEEDS TO BE DONE:
echo =====================================================
echo.
echo 1. Create exam with questions
echo 2. Update student to have selected exam
echo 3. Start server
echo 4. Test start exam page
echo 5. Verify questions display
echo.

echo STEP 1: FIX DATABASE
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from START_EXAM_PAGE_FIX.sql
echo 4. Verify exam has questions
echo.

echo STEP 2: START SERVER
echo 1. Server is starting on port 8083
echo 2. Wait for "ACCEPTING_TRAFFIC" message
echo 3. Check for startup errors
echo.

echo STEP 3: TEST START EXAM PAGE
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should see start exam page
echo.

echo =====================================================
echo EXPECTED START EXAM PAGE:
echo =====================================================
echo.
echo - Title: "Online Examination System"
echo - Exam Name: BSC CS
echo - Subject: BOOTSTRAP
echo - Questions: 10 available
echo - Radio buttons for options
echo - Submit button
echo - Debug information panel
echo.

echo =====================================================
echo EXAM PAGE FEATURES:
echo =====================================================
echo.
echo 1. Exam Header
echo    - Shows exam name and subject
echo    - Shows user information
echo.
echo 2. Debug Panel
echo    - Shows question count
echo    - Shows exam details
echo    - Helps with troubleshooting
echo.
echo 3. Questions Section
echo    - Each question on separate card
echo    - Radio buttons for A, B, C, D
echo    - Clear question text
echo.
echo 4. Submit Section
echo    - Submit button at bottom
echo    - Validates all answers
echo    - Saves results to database
echo.

echo =====================================================
echo URL STRUCTURE:
echo =====================================================
echo.
echo Student Dashboard: /student/dashboard
echo Start Exam Button: /student/exam/start/{examId}
echo Exam Page: exam_simple.html
echo Submit Exam: /exam/submit
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If start exam page doesn't show:
echo 1. Check exam exists in database
echo 2. Check questions exist
echo 3. Check student has selected exam
echo 4. Check server console for errors
echo 5. Check browser console for errors
echo.

echo =====================================================
echo VERIFICATION:
echo =====================================================
echo.
echo After clicking "Start Exam":
echo 1. URL should change to: /student/exam/start/{examId}
echo 2. Page title: "Online Examination"
echo 3. Should see exam header with details
echo 4. Should see debug information panel
echo 5. Should see questions with radio buttons
echo 6. Should see submit button
echo.

echo Opening SQL file...
notepad START_EXAM_PAGE_FIX.sql

echo.
echo =====================================================
echo NEXT STEPS:
echo =====================================================
echo 1. Run SQL fix
echo 2. Wait for server to start
echo 3. Test start exam page
echo 4. Verify questions display
echo 5. Test submit functionality
echo.

pause
