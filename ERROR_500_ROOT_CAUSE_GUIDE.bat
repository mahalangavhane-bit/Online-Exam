@echo off
echo =====================================================
echo DEBUG ERROR 500 ROOT CAUSE - COMPLETE DATABASE RESET
echo =====================================================

echo.
echo SERVER ERROR PERSISTS:
echo - ERROR 500 still occurring
echo - Server dispatching to /error
echo - Status 500 maintained
echo - Need root cause analysis
echo.

echo =====================================================
echo ROOT CAUSE ANALYSIS:
echo =====================================================
echo.
echo 1. Database Inconsistency:
echo    - Multiple exam IDs without questions
echo    - Student selection pointing to non-existent exam
echo    - Orphaned questions in database
echo    - Exam metadata missing
echo.
echo 2. Template Mismatch:
echo    - Controller returns "exam_window_fixed"
echo    - Template might have syntax issues
echo    - Field names not matching database
echo.
echo 3. Controller Logic Issues:
echo    - startExam method throwing exceptions
echo    - Question retrieval failing
echo    - Model attributes not set correctly
echo.

echo =====================================================
echo COMPLETE SOLUTION:
echo =====================================================
echo.
echo STEP 1: DATABASE RESET AND CLEANUP
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run DEBUG_ERROR_500_ROOT_CAUSE.sql
echo 4. This will:
echo    - Clean up orphaned questions
echo    - Remove invalid exams
echo    - Create clean exam ID 1
echo    - Add 5 working Bootstrap questions
echo    - Force update student to exam ID 1
echo    - Verify complete setup
echo.

echo STEP 2: VERIFY SERVER STARTUP
echo 1. Server should start without ERROR 500
echo 2. Look for "ACCEPTING_TRAFFIC" message
echo 3. Check for no dispatcher errors
echo 4. Verify clean startup logs
echo.

echo STEP 3: TEST EXAM FUNCTIONALITY
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should load exam_window_fixed.html
echo 5. Should see 5 Bootstrap questions
echo.

echo =====================================================
echo WHAT THE FIX DOES:
echo =====================================================
echo.
echo 🧹 Database Cleanup:
echo    - DELETE FROM questions WHERE exam_id NOT IN (SELECT id FROM exams)
echo    - DELETE FROM exams WHERE id NOT IN (SELECT selected_exam_id FROM users)
echo    - Removes all orphaned data
echo.
echo 🆕 Clean Setup:
echo    - Creates exam ID 1: BSC CS - BOOTSTRAP
echo    - Adds 5 simple Bootstrap questions
echo    - Updates student to use exam ID 1
echo    - Ensures data consistency
echo.
echo 🔍 Verification:
echo    - Shows exact questions to be displayed
echo    - Verifies student selection
echo    - Confirms exam metadata
echo.

echo =====================================================
打开 SQL 文件...
echo Opening SQL file...
notepad DEBUG_ERROR_500_ROOT_CAUSE.sql

echo.
echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================
echo.
echo After complete database reset:
echo ✅ No orphaned questions
echo ✅ No invalid exams
echo ✅ Clean exam ID 1 with questions
echo ✅ Student properly linked to exam ID 1
echo ✅ No data inconsistencies
echo.
echo Server behavior:
echo ✅ Starts without ERROR 500
echo ✅ No dispatcher errors
echo ✅ Clean startup logs
echo ✅ Normal operation
echo.
echo Application functionality:
echo ✅ Login works
echo ✅ Dashboard loads
echo ✅ Start Exam button works
echo ✅ exam_window_fixed.html loads
echo ✅ Questions display correctly
echo ✅ Timer works
echo ✅ Submit button works

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If ERROR 500 still occurs:
echo 1. Check MySQL connection
echo 2. Verify SQL execution
echo 3. Check exam_window_fixed.html syntax
echo 4. Check StudentController.startExam method
echo 5. Check database constraints
echo 6. Check server logs for stack trace

echo =====================================================
echo VERIFICATION QUERIES:
echo =====================================================
echo.
echo 1. Check exam exists:
echo    SELECT * FROM exams WHERE id = 1;
echo.
echo 2. Check questions exist:
echo    SELECT COUNT(*) FROM questions WHERE exam_id = 1;
echo.
echo 3. Check student selection:
echo    SELECT selected_exam_id FROM users WHERE email = 'mahi@gmail.com';
echo.
echo 4. Check questions to be displayed:
echo    SELECT * FROM questions WHERE exam_id = 1 ORDER BY id;

echo =====================================================
echo SUCCESS CRITERIA:
echo =====================================================
echo.
echo 🎯 Complete Success When:
echo    ✅ Database completely clean
echo    ✅ No orphaned data
echo    ✅ Exam ID 1 exists with questions
echo    ✅ Student linked to exam ID 1
echo    ✅ Server starts without ERROR 500
echo    ✅ No dispatcher errors
echo    ✅ exam_window_fixed.html loads
echo    ✅ Questions display correctly
echo    ✅ Complete exam flow works
echo    ✅ No server errors in logs

pause
