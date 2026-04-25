@echo off
echo =====================================================
echo EXAM ID 17 ERROR - COMPLETE FIX
echo =====================================================

echo.
echo PROBLEM IDENTIFIED:
echo - Error on: http://localhost:8083/student/exam/start/17
echo - Exam ID 17 doesn't exist in database
echo - Need to create exam ID 17 with questions
echo.

echo STEP 1: CREATE EXAM ID 17
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from FIX_EXAM_ID_17.sql
echo 4. Verify exam ID 17 exists
echo.

echo STEP 2: UPDATE STUDENT SELECTION
echo - Student will be updated to use exam ID 17
echo - mahi@gmail.com will have exam ID 17 selected
echo - Start Exam button will link to correct exam
echo.

echo STEP 3: TEST EXAM START
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should go to: /student/exam/start/17
echo 5. Should load exam page with questions
echo.

echo =====================================================
echo WHY EXAM ID 17 ERROR:
echo =====================================================
echo.
echo 1. Exam ID 17 doesn't exist in database
echo 2. No questions for exam ID 17
echo 3. Student has wrong exam selected
echo 4. URL mapping issue
echo.

echo =====================================================
echo WHAT THE FIX DOES:
echo =====================================================
echo.
echo 1. Creates exam ID 17 (BSC CS - BOOTSTRAP)
echo 2. Creates 10 sample questions
echo 3. Updates student to use exam ID 17
echo 4. Verifies all data exists
echo.

echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================
echo.
echo Exam ID: 17
echo Exam Name: BSC CS
echo Subject: BOOTSTRAP
echo Questions: 10 available
echo Student: mahi@gmail.com
echo Selected Exam: 17
echo Start Exam: Should work
echo.

echo Opening SQL file...
notepad FIX_EXAM_ID_17.sql

echo.
echo =====================================================
echo ALTERNATIVE URLS TO TEST:
echo =====================================================
echo.
echo Test 1: Original URL
echo http://localhost:8083/student/exam/start/17
echo.
echo Test 2: Student Dashboard
echo http://localhost:8083/student/dashboard
echo.
echo Test 3: Check if exam exists
echo http://localhost:8083/student/exam/list
echo.

echo =====================================================
echo VERIFICATION STEPS:
echo =====================================================
echo.
echo 1. Run SQL fix
echo 2. Check exam ID 17 exists
echo 3. Verify 10 questions created
echo 4. Check student has exam ID 17
echo 5. Test exam start URL
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If still error:
echo 1. Check server console for stack trace
echo 2. Verify exam ID 17 exists
echo 3. Check questions for exam ID 17
echo 4. Verify student session
echo 5. Check URL mapping
echo.

pause
