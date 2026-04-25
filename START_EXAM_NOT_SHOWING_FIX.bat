@echo off
echo =====================================================
echo START_EXAM PAGE NOT SHOWING - IMMEDIATE FIX
echo =====================================================

echo.
echo PROBLEM:
echo - start_exam.html page is not showing
echo - Server stopped unexpectedly
echo - Need immediate fix to get exam working
echo.

echo =====================================================
echo ROOT CAUSE ANALYSIS:
echo =====================================================
echo.
echo 1. Server stopped (BUILD FAILURE)
echo 2. Database might not have exam data
echo 3. Student might not have selected exam
echo 4. start_exam.html template might have issues
echo.

echo =====================================================
echo IMMEDIATE SOLUTION:
echo =====================================================
echo.
echo STEP 1: FIX DATABASE
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run IMMEDIATE_START_EXAM_FIX.sql
echo 4. This creates simple exam with 5 questions
echo.

echo STEP 2: RESTART SERVER
echo 1. Server is starting automatically
echo 2. Wait for "ACCEPTING_TRAFFIC" message
echo 3. Check for startup errors
echo.

echo STEP 3: TEST EXAM START
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should show start_exam.html page
echo.

echo =====================================================
echo WHAT THE FIX DOES:
echo =====================================================
echo.
echo 1. Creates exam ID 1 (BSC CS - BOOTSTRAP)
echo 2. Adds 5 simple Bootstrap questions
echo 3. Updates student to use exam ID 1
echo 4. Verifies all data exists
echo.

echo =====================================================
echo SIMPLIFIED APPROACH:
echo =====================================================
echo.
echo Instead of complex 4 Module Exam:
echo - Using simple BSC CS exam
echo - Bootstrap subject (easier)
echo - 5 questions only
echo - Quick to setup and test
echo.

echo =====================================================
echo EXPECTED RESULT:
echo =====================================================
echo.
echo After fix:
echo - Server starts successfully
echo - Student has exam ID 1 selected
echo - Start Exam button works
echo - start_exam.html page shows
echo - Questions display correctly
echo.

echo =====================================================
echo TROUBLESHOOTING STEPS:
echo =====================================================
echo.
echo If still not working:
echo 1. Check server console for errors
echo 2. Verify exam ID 1 exists
echo 3. Check questions for exam ID 1
echo 4. Verify student selection
echo 5. Check start_exam.html template
echo.

echo =====================================================
echo VERIFICATION CHECKS:
echo =====================================================
echo.
echo 1. Server status:
echo    - Look for "ACCEPTING_TRAFFIC" message
echo.
echo 2. Database check:
echo    SELECT * FROM exams WHERE id = 1;
echo    SELECT COUNT(*) FROM questions WHERE exam_id = 1;
echo.
echo 3. Student check:
echo    SELECT selected_exam_id FROM users WHERE email = 'mahi@gmail.com';
echo.
echo 4. Exam start test:
echo    http://localhost:8083/student/exam/start/1
echo.

echo Opening SQL file...
notepad IMMEDIATE_START_EXAM_FIX.sql

echo.
echo =====================================================
echo ALTERNATIVE IF NEEDED:
echo =====================================================
echo.
echo If exam ID 1 doesn't work:
echo 1. Try exam ID 17 (from previous setup)
echo 2. Update student to use working exam ID
echo 3. Test with different exam ID
echo 4. Check StudentController URL mapping
echo.

echo =====================================================
echo SUCCESS CRITERIA:
echo =====================================================
echo.
echo ✅ Server starts without errors
echo ✅ Database has exam and questions
echo ✅ Student has exam selected
echo ✅ Start Exam button works
echo ✅ start_exam.html page loads
echo ✅ Questions display
echo ✅ Submit button works
echo.

pause
