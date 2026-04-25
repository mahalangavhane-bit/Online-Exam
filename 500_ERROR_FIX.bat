@echo off
echo =====================================================
echo 500 INTERNAL SERVER ERROR - COMPLETE FIX
echo =====================================================

echo.
echo PROBLEM IDENTIFIED:
echo - 500 Internal Server Error when clicking "Start Exam"
echo - Server stopped unexpectedly
echo - Need to restart server and fix database issues
echo.

echo STEP 1: FIX DATABASE ISSUES
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from FIX_500_ERROR.sql
echo 4. Verify all data exists
echo.

echo STEP 2: RESTART SERVER
echo 1. Wait for server to start completely
echo 2. Look for "ACCEPTING_TRAFFIC" message
echo 3. Check for any startup errors
echo.

echo STEP 3: TEST EXAM START
echo 1. Login as: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should work without 500 error
echo.

echo =====================================================
echo COMMON 500 ERROR CAUSES:
echo =====================================================
echo.
echo 1. Student has no selected exam
echo 2. Exam doesn't exist in database
echo 3. No questions available for exam
echo 4. Database connection issues
echo 5. NullPointerException in code
echo 6. Missing required data
echo.

echo =====================================================
echo WHAT THE SQL FIX DOES:
echo =====================================================
echo.
echo 1. Creates BSC CS exam if missing
echo 2. Creates 5 sample Bootstrap questions
echo 3. Updates mahi@gmail.com to have selected exam
echo 4. Verifies all required data exists
echo.

echo =====================================================
echo EXPECTED RESULTS AFTER FIX:
echo =====================================================
echo.
echo Student: Mahi
echo Email: mahi@gmail.com
echo Selected Exam: BSC CS (ID: 1)
echo Subject: BOOTSTRAP
echo Available Questions: 5+
echo Start Exam: Should work
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If still 500 error:
echo 1. Check server console for stack trace
echo 2. Look for NullPointerException
echo 3. Verify database connection
echo 4. Check exam ID exists
echo 5. Verify questions exist
echo.

echo Opening SQL file...
notepad FIX_500_ERROR.sql

echo.
echo =====================================================
echo NEXT STEPS:
echo =====================================================
echo 1. Run the SQL fix
echo 2. Wait for server to start
echo 3. Test exam start
echo 4. Report if still getting 500 error
echo.

pause
