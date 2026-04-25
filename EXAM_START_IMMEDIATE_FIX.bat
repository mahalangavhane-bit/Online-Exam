@echo off
echo =====================================================
echo EXAM START PAGE NOT LOADING - IMMEDIATE FIX
echo =====================================================

echo.
echo PROBLEM:
echo - Exam start page not loading
echo - Server keeps stopping
echo - Need immediate fix
echo.

echo STEP 1: RUN DATABASE FIX
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from QUICK_EXAM_FIX.sql
echo 4. Verify data exists
echo.

echo STEP 2: RESTART SERVER
echo 1. Server will restart automatically
echo 2. Wait for "ACCEPTING_TRAFFIC" message
echo 3. Check for startup errors
echo.

echo STEP 3: TEST EXAM START
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should load exam page
echo.

echo =====================================================
echo WHY EXAM PAGE NOT LOADING:
echo =====================================================
echo.
echo 1. Student has no selected exam
echo 2. Exam doesn't exist in database
echo 3. No questions available
echo 4. Server startup issues
echo 5. Database connection problems
echo.

echo =====================================================
echo WHAT THE FIX DOES:
echo =====================================================
echo.
echo 1. Creates BSC CS exam (BOOTSTRAP)
echo 2. Creates 3 sample questions
echo 3. Updates mahi@gmail.com with selected exam
echo 4. Verifies all data exists
echo.

echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================
echo.
echo Student: Mahi
echo Email: mahi@gmail.com
echo Selected Exam: BSC CS
echo Subject: BOOTSTRAP
echo Questions: 3 available
echo Start Exam: Should work
echo.

echo Opening SQL file...
notepad QUICK_EXAM_FIX.sql

echo.
echo =====================================================
echo ALTERNATIVE TESTS:
echo =====================================================
echo.
echo Test 1: Direct URL
echo http://localhost:8083/student/exam/start/1
echo.
echo Test 2: Check Student Dashboard
echo http://localhost:8083/student/dashboard
echo.
echo Test 3: Verify Login
echo http://localhost:8083/login
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If still not working:
echo 1. Check server console for errors
echo 2. Verify database connection
echo 3. Check exam ID exists
echo 4. Verify questions exist
echo 5. Check student session
echo.

pause
