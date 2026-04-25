@echo off
echo =====================================================
echo EXAM WINDOW SHOW - COMPLETE GUIDE
echo =====================================================

echo.
echo YOUR REQUIREMENT:
echo - When you click "Start Exam"
echo - Exam window should show/display
echo - Should see exam questions
echo - Should be able to take exam
echo.

echo =====================================================
echo CURRENT SETUP:
echo =====================================================
echo.
echo 1. StudentController returns "exam_simple"
echo 2. exam_simple.html template exists
echo 3. Shows debug information
echo 4. Displays questions with radio buttons
echo 5. Has submit functionality
echo.

echo =====================================================
echo WHAT NEEDS TO BE DONE:
echo =====================================================
echo.
echo 1. Create exam ID 17 with questions
echo 2. Update student to use exam ID 17
echo 3. Start server
echo 4. Test exam start
echo 5. Verify exam window shows
echo.

echo STEP 1: FIX DATABASE
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from EXAM_WINDOW_FIX.sql
echo 4. Verify exam ID 17 has questions
echo.

echo STEP 2: START SERVER
echo 1. Server should start on port 8083
echo 2. Wait for "ACCEPTING_TRAFFIC" message
echo 3. Check for startup errors
echo.

echo STEP 3: TEST EXAM WINDOW
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should see exam window with questions
echo.

echo =====================================================
echo EXPECTED EXAM WINDOW:
echo =====================================================
echo.
echo - Title: "Online Examination System"
echo - Exam Name: BSC CS
echo - Subject: BOOTSTRAP
echo - Questions: 5 available
echo - Radio buttons for options
echo - Submit button
echo - Timer (if implemented)
echo.

echo =====================================================
echo EXAM WINDOW FEATURES:
echo =====================================================
echo.
echo 1. Debug Information Panel
echo    - Shows exam details
echo    - Shows question count
echo    - Shows user info
echo.
echo 2. Questions Display
echo    - Each question on separate card
echo    - Radio buttons for options
echo    - Option A, B, C, D
echo.
echo 3. Submit Functionality
echo    - Submit button at bottom
echo    - Validates answers
echo    - Saves results
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If exam window doesn't show:
echo 1. Check exam ID 17 exists
echo 2. Check questions exist
echo 3. Check student has exam selected
echo 4. Check server console for errors
echo 5. Check browser console for errors
echo.

echo =====================================================
echo VERIFICATION:
echo =====================================================
echo.
echo After clicking "Start Exam":
echo 1. URL should be: /student/exam/start/17
echo 2. Page title: "Online Examination"
echo 3. Should see exam header
echo 4. Should see questions
echo 5. Should see submit button
echo.

echo Opening SQL file...
notepad EXAM_WINDOW_FIX.sql

echo.
echo =====================================================
echo NEXT STEPS:
echo =====================================================
echo 1. Run SQL fix
echo 2. Start server
echo 3. Test exam window
echo 4. Verify questions display
echo 5. Test submit functionality
echo.

pause
